onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc"  -L xil_defaultlib -L xilinx_vip -L xpm -L axi_infrastructure_v1_1_0 -L processing_system7_vip_v1_0_25 -L axi_datamover_v5_1_38 -L axi_sg_v4_1_21 -L axi_dma_v7_1_38 -L proc_sys_reset_v5_0_17 -L smartconnect_v1_0 -L axi_register_slice_v2_1_37 -L generic_baseblocks_v2_1_2 -L fifo_generator_v13_2_15 -L axi_data_fifo_v2_1_37 -L axi_crossbar_v2_1_39 -L axi_protocol_converter_v2_1_38 -L axi_clock_converter_v2_1_36 -L blk_mem_gen_v8_4_13 -L axi_dwidth_converter_v2_1_38 -L xlconcat_v2_1_7 -L axi_lite_ipif_v3_1_0 -L interrupt_control_v3_2_0 -L axi_gpio_v2_0_38 -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -lib xil_defaultlib xil_defaultlib.tb_fsm_image xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {tb_fsm_image.udo}

run 1000ns

quit -force
