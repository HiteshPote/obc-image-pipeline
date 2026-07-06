`timescale 1ns / 1ps

import axi_vip_pkg::*;
import image_pipeline_axi_vip_0_0_pkg::*;

module tb_fsm_image();

localparam NUM_PIXELS = 4096;
localparam BYTES_PER_PIX = 4;
localparam FRAME_BYTES = NUM_PIXELS * BYTES_PER_PIX;

wire clk;
wire rst_n;
reg clk_r = 0;
reg rst_n_r = 0;
assign clk = clk_r;
assign rst_n = rst_n_r;

always #10 clk_r = ~clk_r;

logic [31:0] s_axis_tdata = 0;
logic s_axis_tvalid = 0;
logic s_axis_tlast = 0;
wire s_axis_tready;
logic [3:0] s_axis_tkeep = 4'hF;

logic [15:0] frame_mem [0:8191];
initial $readmemh("frame_hyperspectral_16x16.mem", frame_mem);

wire ADCS_LED;

image_pipeline_axi_vip_0_0_mst_t master_agent;

// DUT Instantiation
image_pipeline_wrapper DUT (
    .ADCS_LED(ADCS_LED),

    .DDR_addr(),
    .DDR_ba(),
    .DDR_cas_n(),
    .DDR_ck_n(),
    .DDR_ck_p(),
    .DDR_cke(),
    .DDR_cs_n(),
    .DDR_dm(),
    .DDR_dq(),
    .DDR_dqs_n(),
    .DDR_dqs_p(),
    .DDR_odt(),
    .DDR_ras_n(),
    .DDR_reset_n(),
    .DDR_we_n(),

    .FIXED_IO_ddr_vrn(),
    .FIXED_IO_ddr_vrp(),
    .FIXED_IO_mio(),
    .FIXED_IO_ps_clk(clk),
    .FIXED_IO_ps_porb(rst_n),
    .FIXED_IO_ps_srstb(rst_n),

    .S_AXIS_S2MM_0_tdata(s_axis_tdata),
    .S_AXIS_S2MM_0_tkeep(s_axis_tkeep),
    .S_AXIS_S2MM_0_tlast(s_axis_tlast),
    .S_AXIS_S2MM_0_tready(s_axis_tready),
    .S_AXIS_S2MM_0_tvalid(s_axis_tvalid)
);

initial begin
    $dumpfile("tb_fsm_image.vcd");
    $dumpvars(0, tb_fsm_image);
end

// Tasks
localparam DMA_BASE = 32'h4040_0000;
localparam GPIO_BASE = 32'h4120_0000;

localparam S2MM_DMACR = 32'h30;
localparam S2MM_DA = 32'h48;
localparam S2MM_LENGTH = 32'h58;

task configure_dma();
    xil_axi_resp_t resp;

    master_agent.AXI4LITE_WRITE_BURST(DMA_BASE + S2MM_DMACR, 0, 32'h1001, resp);
    master_agent.AXI4LITE_WRITE_BURST(DMA_BASE + S2MM_DA, 0, 32'h1000_0000, resp);
    master_agent.AXI4LITE_WRITE_BURST(DMA_BASE + S2MM_LENGTH, 0, FRAME_BYTES, resp);

    $display("[%0t] DMA configured", $time);
endtask

task trigger_fsm();
    xil_axi_resp_t resp;

    $display("[%0t] fsm_start asserting via GPIO", $time);
    master_agent.AXI4LITE_WRITE_BURST(GPIO_BASE, 0, 32'h0000_0001, resp);

    repeat(2) @(posedge clk);

    $display("[%0t] fsm_start deasserting via GPIO", $time);
    master_agent.AXI4LITE_WRITE_BURST(GPIO_BASE, 0, 32'h0000_0000, resp);
endtask

task send_test_frame(input int num_pixels);
    int i;

    $display("[%0t] Sending synthetic test frame", $time);

    for (i = 0; i < num_pixels; i++) begin
        @(posedge clk);
        s_axis_tvalid = 1;
        s_axis_tdata = {frame_mem[2*i+1], frame_mem[2*i]};
        s_axis_tlast = (i == num_pixels - 1);
        @(posedge clk iff s_axis_tready);
        s_axis_tvalid = 0;
    end

    s_axis_tlast = 0;

    $display("[%0t] Frame sent. Waiting for DMA done.", $time);
endtask

// Simulation sequence
initial begin
    #200000;
    $display("[%0t] Watchdog Timeout", $time);
    $fatal(1, "Simulation terminated");
end

initial begin
    master_agent = new("master_agent", DUT.image_pipeline_i.axi_vip_0.inst.IF);
    master_agent.start_master();
    $display("[%0t] AXI VIP started", $time);

    #320;
    rst_n_r = 1;
    $display("[%0t] Reset released", $time);

    @(posedge clk);
    DUT.image_pipeline_i.processing_system7_0.inst.fpga_soft_reset(32'h0);

    wait(DUT.image_pipeline_i.rst_ps7_0_50M_peripheral_aresetn == 1'b1);
    $display("[%0t] System ready", $time);

    DUT.image_pipeline_i.processing_system7_0.inst.set_slave_profile("S_AXI_HP0", 2'b00);

    configure_dma();
    trigger_fsm();
    send_test_frame(NUM_PIXELS);

    wait(DUT.image_pipeline_i.fsm_image_0.inst.dma_done === 1'b1);
    $display("[%0t] DMA interrupt received", $time);

    @(posedge ADCS_LED);
    @(negedge ADCS_LED);
    $display("[%0t] Simulation Passed", $time);
    #200;
    $finish;
end

// FSM State Tracker
always @(DUT.image_pipeline_i.fsm_image_0.inst.current_state)
begin
    case(DUT.image_pipeline_i.fsm_image_0.inst.current_state)
        2'b00: $display("[%0t] Checkpoint: FSM entered IDLE", $time);
        2'b01: $display("[%0t] Checkpoint: FSM entered INGEST_IMAGE", $time);
        2'b10: $display("[%0t] Checkpoint: FSM entered IMAGE_MANIPULATE", $time);
        2'b11: begin
               $display("[%0t] Checkpoint: FSM entered TRIGGER_ADCS", $time);
               $display("[%0t] Checkpoint: adcs_tx asserted = %b", $time, DUT.image_pipeline_i.fsm_image_0.inst.adcs_tx);
               end
        default: $display("[%0t] FSM in unknown state", $time);
    endcase
end

endmodule
