# OBC Image Pipeline Documentation

## Objective

Build a basic image pipeline that simulates an OBC triggering image capture and processing. The pipeline takes a trigger from the OBC, ingests a 16×16 patch extracted from Hyperion satellite imagery from an AXI stream via DMA, FSM signals image processing done, and fires an ADCS pointing command as output.

## Design

On hardware, the PS governs the overall sequence and initiates configuration of the data path.

### 1. DMA Configuration

- The DMA is configured via the AXI-Lite interface.
- This configuration enables the DMA to receive incoming image data.
- The AXI-Lite interface is used to program the DMA's destination address register with a DDR address; the DMA then writes the incoming image data to that address.
- A dedicated control wire is defined and driven high to trigger the FSM once configuration is complete.

### 2. FSM Start

Upon receiving the trigger signal, the FSM transitions out of `IDLE` and begins pipeline execution.

### 3. INGEST_IMAGE

- Image data arrives through a continuous live stream.
- The AXI4-Stream bus carries the incoming pixel stream, which requires a handshake protocol to synchronize data transfer between source and DMA.
- The DMA writes the incoming data words into DDR memory.
- The transfer covers a fixed, predetermined number of bytes per frame.

### 4. IMAGE_MANIPULATE

In a full OBC implementation, this stage would route the image through a data processing path. For the current design, the FSM advances to the next state regardless.

### 5. TRIGGER_ADCS

- The FSM asserts the final state, driving a designated GPIO output high.
- This GPIO signal serves as the notification mechanism to inform the ADCS that a pointing command has occurred.

## Implementation

### 1. FSM Design (`fsm_image.v`)

FSM module with the following ports: `clk`, `rst_n`, `fsm_start`, `dma_done` as inputs, and `adcs_tx` as a combinational output.

Defined four states with 2-bit encoding: `IDLE` (`2'b00`), `INGEST_IMAGE` (`2'b01`), `IMAGE_MANIPULATE` (`2'b10`), `TRIGGER_ADCS` (`2'b11`).

Declared two registers: `current_state` and `next_state`.

Uses a 2 process design:

- **Process 1 (clocked):** state register that resets to `IDLE` on active low reset, otherwise advances to `next_state`.
- **Process 2 (combinational):** defaults `adcs_tx` to 0 and `next_state` to `current_state`, then uses a case statement: `IDLE` waits for `fsm_start`, `INGEST_IMAGE` waits for `dma_done`, `IMAGE_MANIPULATE` moves unconditionally to `TRIGGER_ADCS`, and `TRIGGER_ADCS` asserts `adcs_tx` and returns to `IDLE`.

### 2. Block Design (`image_pipeline.bd`)

![Block Design](images/block_design.png)

Block Design integrates the PS7, AXI DMA, AXI GPIO, and a custom RTL module (`fsm_image.v`) into one hardware block. Its control path uses AXI SmartConnect, the data path uses AXI Interconnect.

AXI DMA base address is `0x4040_0000`, AXI GPIO base address is `0x4120_0000`. Both sit on the control path AXI SmartConnect.

We have the following IPs: `processing_system7_0`, `axi_dma_0`, `axi_smc` (SmartConnect for control path), `axi_mem_intercon` (AXI Interconnect for data path), `rst_ps7_0_50M`, `axi_gpio_0`, `axi_vip_0`, `xlconcat_0`, and `fsm_image_0` as the RTL module. Validated the design, status confirmed as true in the `.bd` file.

Auto-generated wrapper exposes: `ADCS_LED` as top-level output, all `DDR_*` and `FIXED_IO_*` ports as inout, and the AXI stream interface (`S_AXIS_S2MM_0_tdata[31:0]`, `tkeep[3:0]`, `tlast`, `tready`, `tvalid`) for DMA ingestion.

### 3. Testbench (`tb_fsm_image.sv`)

Testbench in SystemVerilog with a 20ns clock (50 MHz). Used `image_pipeline_axi_vip_0_0_mst_t` as the AXI VIP master agent to mock the Zynq PS. AXI VIP sits in the block design acting as a fake PS master. It can issue AXI4-Lite reads and writes over the bus.

Used a real 16×16 pixel, 32-band patch extracted from a NASA EO-1 Hyperion satellite scene (480–860nm) as the test frame. The patch was pulled from the raw `.L1R` data, converted to a `$readmemh` compatible `.mem` file.

We have three tasks:

- **`configure_dma()`** — Writes `0x1001` to DMACR to enable the DMA and interrupt on complete, sets the destination address DA to `0x1000_0000` as the DDR target, then writes `FRAME_BYTES = 16,384` to the length register to arm the transfer.
- **`trigger_fsm()`** — Writes `0x1` to GPIO at `0x4120_0000` to assert `fsm_start`, waits 2 clock cycles, then writes `0x0` to deassert it, pushing the FSM from `IDLE` into `INGEST_IMAGE`.
- **`send_test_frame()`** — Loops 4,096 times, sourcing real data from `frame_mem` (loaded via `$readmemh`), packing two 16 bit samples per 32 bit beat, waiting for the `tready` handshake, then deasserting `tvalid`. `tlast` is asserted only on the final beat to signal end of frame.

After the frame is sent, the testbench waits for `dma_done` to assert, indicating the DMA interrupt was received, then waits for `ADCS_LED` to rise, confirming the FSM reached `TRIGGER_ADCS`, and finally waits for it to fall, confirming the FSM returned to `IDLE`.

## Verification

Verified FSM state sequences `00 → 01 → 10 → 11 → 00` in waveform, DMA interrupt received, `adcs_tx` asserted, real pixel values confirmed landing in the DDR write port, final "Simulation Passed" timestamp.

![Waveform](images/waveform.png)

## Difficulties

### Block Design

- Connection automation sometimes chooses the wrong ports to connect to. Don't trust it blindly — always double-check.
- Don't connect reset pins directly to your PS clock reset. Run it through the PS reset IP first. Otherwise the reset signals may not be clock-domain synced, among other issues, causing metastability.

### Testbench

- In simulation, the Zynq PS  doesn't come out of reset on its own.
  Fix: Testbench calls `fpga_soft_reset` to bring the PS VIP out of reset, waits for all peripherals to come out of reset via `peripheral_aresetn`, and then starts the actual test.
- `clk` and `rst_n` were declared as `reg` in the testbench since they needed to be driven procedurally, but the Zynq wrapper's `FIXED_IO` ports are `inout`, and a `reg` cannot be connected to an `inout` port in SystemVerilog. This caused elaboration to fail.
  Fix: Introduced intermediate `wire clk` and `wire rst_n` to connect to the inout ports, driven by `reg clk_r` and `reg rst_n_r` via assign statements. The `reg` handles the procedural driving, the `wire` handles the port connection.
- Changed the width of the buffer length register from 14 to 23 in the AXI DMA IP. It defaults to 14 bits, capping the DMA length register. 
