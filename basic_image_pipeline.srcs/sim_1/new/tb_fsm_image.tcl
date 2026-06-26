set projdir [get_property DIRECTORY [current_project]]
set wcfg "$projdir/basic_image_pipeline.srcs/sim_1/new/tb_fsm_image_behav.wcfg"
if { ![file exists $wcfg] } {
    set wcfg "$projdir/basic_image_pipeline.srcs/sim_1/imports/new/tb_fsm_image_behav.wcfg"
}
if { ![file exists $wcfg] } {
    set wcfg [file normalize "$projdir/../basic_image_pipeline.srcs/sim_1/new/tb_fsm_image_behav.wcfg"]
}
catch {open_wave_config $wcfg}
run -all

