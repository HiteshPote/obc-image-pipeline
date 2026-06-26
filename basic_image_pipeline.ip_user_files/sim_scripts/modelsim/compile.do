vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xilinx_vip
vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/axi_infrastructure_v1_1_0
vlib modelsim_lib/msim/processing_system7_vip_v1_0_25
vlib modelsim_lib/msim/axi_datamover_v5_1_38
vlib modelsim_lib/msim/axi_sg_v4_1_21
vlib modelsim_lib/msim/axi_dma_v7_1_38
vlib modelsim_lib/msim/proc_sys_reset_v5_0_17
vlib modelsim_lib/msim/smartconnect_v1_0
vlib modelsim_lib/msim/axi_register_slice_v2_1_37
vlib modelsim_lib/msim/generic_baseblocks_v2_1_2
vlib modelsim_lib/msim/fifo_generator_v13_2_15
vlib modelsim_lib/msim/axi_data_fifo_v2_1_37
vlib modelsim_lib/msim/axi_crossbar_v2_1_39
vlib modelsim_lib/msim/axi_protocol_converter_v2_1_38
vlib modelsim_lib/msim/axi_clock_converter_v2_1_36
vlib modelsim_lib/msim/blk_mem_gen_v8_4_13
vlib modelsim_lib/msim/axi_dwidth_converter_v2_1_38
vlib modelsim_lib/msim/xlconcat_v2_1_7
vlib modelsim_lib/msim/axi_lite_ipif_v3_1_0
vlib modelsim_lib/msim/interrupt_control_v3_2_0
vlib modelsim_lib/msim/axi_gpio_v2_0_38

vmap xilinx_vip modelsim_lib/msim/xilinx_vip
vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap axi_infrastructure_v1_1_0 modelsim_lib/msim/axi_infrastructure_v1_1_0
vmap processing_system7_vip_v1_0_25 modelsim_lib/msim/processing_system7_vip_v1_0_25
vmap axi_datamover_v5_1_38 modelsim_lib/msim/axi_datamover_v5_1_38
vmap axi_sg_v4_1_21 modelsim_lib/msim/axi_sg_v4_1_21
vmap axi_dma_v7_1_38 modelsim_lib/msim/axi_dma_v7_1_38
vmap proc_sys_reset_v5_0_17 modelsim_lib/msim/proc_sys_reset_v5_0_17
vmap smartconnect_v1_0 modelsim_lib/msim/smartconnect_v1_0
vmap axi_register_slice_v2_1_37 modelsim_lib/msim/axi_register_slice_v2_1_37
vmap generic_baseblocks_v2_1_2 modelsim_lib/msim/generic_baseblocks_v2_1_2
vmap fifo_generator_v13_2_15 modelsim_lib/msim/fifo_generator_v13_2_15
vmap axi_data_fifo_v2_1_37 modelsim_lib/msim/axi_data_fifo_v2_1_37
vmap axi_crossbar_v2_1_39 modelsim_lib/msim/axi_crossbar_v2_1_39
vmap axi_protocol_converter_v2_1_38 modelsim_lib/msim/axi_protocol_converter_v2_1_38
vmap axi_clock_converter_v2_1_36 modelsim_lib/msim/axi_clock_converter_v2_1_36
vmap blk_mem_gen_v8_4_13 modelsim_lib/msim/blk_mem_gen_v8_4_13
vmap axi_dwidth_converter_v2_1_38 modelsim_lib/msim/axi_dwidth_converter_v2_1_38
vmap xlconcat_v2_1_7 modelsim_lib/msim/xlconcat_v2_1_7
vmap axi_lite_ipif_v3_1_0 modelsim_lib/msim/axi_lite_ipif_v3_1_0
vmap interrupt_control_v3_2_0 modelsim_lib/msim/interrupt_control_v3_2_0
vmap axi_gpio_v2_0_38 modelsim_lib/msim/axi_gpio_v2_0_38

vlog -work xilinx_vip -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"/home/hp/2026.1/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"/home/hp/2026.1/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"/home/hp/2026.1/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"/home/hp/2026.1/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"/home/hp/2026.1/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"/home/hp/2026.1/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"/home/hp/2026.1/data/xilinx_vip/hdl/axi_vip_if.sv" \
"/home/hp/2026.1/data/xilinx_vip/hdl/clk_vip_if.sv" \
"/home/hp/2026.1/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"/home/hp/2026.1/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/home/hp/2026.1/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"/home/hp/2026.1/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -64 -93  \
"/home/hp/2026.1/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.srcs/sources_1/new/fsm_image.v" \

vlog -work axi_infrastructure_v1_1_0 -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/4d28/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work processing_system7_vip_v1_0_25 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl/processing_system7_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../bd/image_pipeline/ip/image_pipeline_processing_system7_0_0/sim/image_pipeline_processing_system7_0_0.v" \

vcom -work axi_datamover_v5_1_38 -64 -93  \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/0f0c/hdl/axi_datamover_v5_1_rfs.vhd" \

vcom -work axi_sg_v4_1_21 -64 -93  \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/b193/hdl/axi_sg_v4_1_rfs.vhd" \

vcom -work axi_dma_v7_1_38 -64 -93  \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/5b02/hdl/axi_dma_v7_1_rfs.vhd" \

vcom -work xil_defaultlib -64 -93  \
"../../bd/image_pipeline/ip/image_pipeline_axi_dma_0_0/sim/image_pipeline_axi_dma_0_0.vhd" \

vcom -work proc_sys_reset_v5_0_17 -64 -93  \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/9438/hdl/proc_sys_reset_v5_0_rfs.vhd" \

vcom -work xil_defaultlib -64 -93  \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_1/sim/bd_a5ea_psr_aclk_0.vhd" \

vlog -work smartconnect_v1_0 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/sc_util_v1_0_vl_rfs.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/0848/hdl/sc_switchboard_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_2/sim/bd_a5ea_arinsw_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_3/sim/bd_a5ea_rinsw_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_4/sim/bd_a5ea_awinsw_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_5/sim/bd_a5ea_winsw_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_6/sim/bd_a5ea_binsw_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_7/sim/bd_a5ea_aroutsw_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_8/sim/bd_a5ea_routsw_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_9/sim/bd_a5ea_awoutsw_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_10/sim/bd_a5ea_woutsw_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_11/sim/bd_a5ea_boutsw_0.sv" \

vlog -work smartconnect_v1_0 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/sc_node_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_12/sim/bd_a5ea_arni_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_13/sim/bd_a5ea_rni_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_14/sim/bd_a5ea_awni_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_15/sim/bd_a5ea_wni_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_16/sim/bd_a5ea_bni_0.sv" \

vlog -work smartconnect_v1_0 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/3d9a/hdl/sc_mmu_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_17/sim/bd_a5ea_s00mmu_0.sv" \

vlog -work smartconnect_v1_0 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/7785/hdl/sc_transaction_regulator_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_18/sim/bd_a5ea_s00tr_0.sv" \

vlog -work smartconnect_v1_0 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/3051/hdl/sc_si_converter_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_19/sim/bd_a5ea_s00sic_0.sv" \

vlog -work smartconnect_v1_0 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/852f/hdl/sc_axi2sc_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_20/sim/bd_a5ea_s00a2s_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_21/sim/bd_a5ea_sarn_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_22/sim/bd_a5ea_srn_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_23/sim/bd_a5ea_sawn_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_24/sim/bd_a5ea_swn_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_25/sim/bd_a5ea_sbn_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_26/sim/bd_a5ea_s01mmu_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_27/sim/bd_a5ea_s01tr_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_28/sim/bd_a5ea_s01sic_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_29/sim/bd_a5ea_s01a2s_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_30/sim/bd_a5ea_sarn_1.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_31/sim/bd_a5ea_srn_1.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_32/sim/bd_a5ea_sawn_1.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_33/sim/bd_a5ea_swn_1.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_34/sim/bd_a5ea_sbn_1.sv" \

vlog -work smartconnect_v1_0 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/fca9/hdl/sc_sc2axi_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_35/sim/bd_a5ea_m00s2a_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_36/sim/bd_a5ea_m00arn_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_37/sim/bd_a5ea_m00rn_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_38/sim/bd_a5ea_m00awn_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_39/sim/bd_a5ea_m00wn_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_40/sim/bd_a5ea_m00bn_0.sv" \

vlog -work smartconnect_v1_0 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/c7d2/hdl/sc_exit_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_41/sim/bd_a5ea_m00e_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_42/sim/bd_a5ea_m01s2a_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_43/sim/bd_a5ea_m01arn_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_44/sim/bd_a5ea_m01rn_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_45/sim/bd_a5ea_m01awn_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_46/sim/bd_a5ea_m01wn_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_47/sim/bd_a5ea_m01bn_0.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/ip/ip_48/sim/bd_a5ea_m01e_0.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../bd/image_pipeline/ip/image_pipeline_axi_smc_0/bd_0/sim/bd_a5ea.v" \

vcom -work smartconnect_v1_0 -64 -93  \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/21d5/hdl/sc_ultralite_v1_0_rfs.vhd" \

vlog -work smartconnect_v1_0 -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/21d5/hdl/sc_ultralite_v1_0_rfs.sv" \

vlog -work axi_register_slice_v2_1_37 -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/8c55/hdl/axi_register_slice_v2_1_rfs.v" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../bd/image_pipeline/ip/image_pipeline_axi_smc_0/sim/image_pipeline_axi_smc_0.sv" \

vcom -work xil_defaultlib -64 -93  \
"../../bd/image_pipeline/ip/image_pipeline_rst_ps7_0_50M_0/sim/image_pipeline_rst_ps7_0_50M_0.vhd" \

vlog -work generic_baseblocks_v2_1_2 -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/0c28/hdl/generic_baseblocks_v2_1_rfs.v" \

vlog -work fifo_generator_v13_2_15 -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/084a/simulation/fifo_generator_vlog_beh.v" \

vcom -work fifo_generator_v13_2_15 -64 -93  \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/084a/hdl/fifo_generator_v13_2_vh_sim_rfs.vhd" \

vlog -work fifo_generator_v13_2_15 -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/084a/hdl/fifo_generator_v13_2_vl_sim_rfs.v" \

vlog -work axi_data_fifo_v2_1_37 -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/a62a/hdl/axi_data_fifo_v2_1_vl_rfs.v" \

vlog -work axi_crossbar_v2_1_39 -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/eea9/hdl/axi_crossbar_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../bd/image_pipeline/ip/image_pipeline_axi_mem_intercon_upgraded_ipi_imp_xbar_0/sim/image_pipeline_axi_mem_intercon_upgraded_ipi_imp_xbar_0.v" \

vlog -work axi_protocol_converter_v2_1_38 -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/b706/hdl/axi_protocol_converter_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_mem_intercon_imp_auto_pc_0/sim/image_pipeline_axi_mem_intercon_imp_auto_pc_0.v" \

vlog -work axi_clock_converter_v2_1_36 -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/efa9/hdl/axi_clock_converter_v2_1_vl_rfs.v" \

vlog -work blk_mem_gen_v8_4_13 -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/59f9/simulation/blk_mem_gen_v8_4.v" \

vlog -work axi_dwidth_converter_v2_1_38 -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/8ebb/hdl/axi_dwidth_converter_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_mem_intercon_imp_auto_us_0/sim/image_pipeline_axi_mem_intercon_imp_auto_us_0.v" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_mem_intercon_imp_auto_pc_1/sim/image_pipeline_axi_mem_intercon_imp_auto_pc_1.v" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_mem_intercon_imp_auto_us_1/sim/image_pipeline_axi_mem_intercon_imp_auto_us_1.v" \

vlog -work xlconcat_v2_1_7 -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/9c1a/hdl/xlconcat_v2_1_rfs.v" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../bd/image_pipeline/ip/image_pipeline_xlconcat_1_0/sim/image_pipeline_xlconcat_1_0.v" \
"../../bd/image_pipeline/ip/image_pipeline_fsm_image_0_1/sim/image_pipeline_fsm_image_0_1.v" \

vcom -work axi_lite_ipif_v3_1_0 -64 -93  \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/de33/hdl/axi_lite_ipif_v3_1_rfs.vhd" \

vcom -work interrupt_control_v3_2_0 -64 -93  \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/e2ca/hdl/interrupt_control_v3_2_rfs.vhd" \

vcom -work axi_gpio_v2_0_38 -64 -93  \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/6ccd/hdl/axi_gpio_v2_0_rfs.vhd" \

vcom -work xil_defaultlib -64 -93  \
"../../bd/image_pipeline/ip/image_pipeline_axi_gpio_0_0/sim/image_pipeline_axi_gpio_0_0.vhd" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_vip_0_0/sim/image_pipeline_axi_vip_0_0_pkg.sv" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ip/image_pipeline_axi_vip_0_0/sim/image_pipeline_axi_vip_0_0.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../bd/image_pipeline/sim/image_pipeline.v" \
"../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/hdl/image_pipeline_wrapper.v" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L smartconnect_v1_0 -L xilinx_vip "+incdir+../../../../../../2026.1/data/rsb/busdef" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/ec67/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/df05/hdl" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/f0b6/hdl/verilog" "+incdir+../../../basic_image_pipeline.gen/sources_1/bd/image_pipeline/ipshared/00fe/hdl/verilog" "+incdir+/home/hp/2026.1/data/xilinx_vip/include" \
"../../../../../../2026.1/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"../../../../../../2026.1/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"../../../basic_image_pipeline.srcs/sim_1/new/tb_fsm_image.sv" \

vlog -work xil_defaultlib \
"glbl.v"

