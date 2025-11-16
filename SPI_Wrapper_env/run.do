# Set design and testbench variables
set mod {WRAPPER spi_wrapper_if}
set interface spi_wrapper_if_inst
set top spi_wrapper_top

proc start {args} {
    global mod interface top
    puts "Simulate mode ON"
    # Compile design, testbench, and the extra files
    vlog -f src_files.list +cover -covercells +define+SIM

    # Start the simulator
    if {[lsearch -exact $args -none] >= 0} {
        vsim -voptargs=+acc work.$top -classdebug -uvmcontrol=all +UVM_VERBOSITY=UVM_NONE -cover -sv_seed random
    } elseif {[lsearch -exact $args -low] >= 0} {
        vsim -voptargs=+acc work.$top -classdebug -uvmcontrol=all +UVM_VERBOSITY=UVM_LOW -cover -sv_seed random
    } elseif {[lsearch -exact $args -high] >= 0} {
        vsim -voptargs=+acc work.$top -classdebug -uvmcontrol=all +UVM_VERBOSITY=UVM_HIGH -cover -sv_seed random
    } elseif {[lsearch -exact $args -full] >= 0} {
        vsim -voptargs=+acc work.$top -classdebug -uvmcontrol=all +UVM_VERBOSITY=UVM_FULL -cover -sv_seed random
    } elseif {[lsearch -exact $args -debug] >= 0} {
        vsim -voptargs=+acc work.$top -classdebug -uvmcontrol=all +UVM_VERBOSITY=UVM_DEBUG -cover -sv_seed random
    } elseif {[lsearch -exact $args -medium] >= 0} {
        vsim -voptargs=+acc work.$top -classdebug -uvmcontrol=all +UVM_VERBOSITY=UVM_MEDIUM -cover -sv_seed random
    } else {
        vsim -voptargs=+acc work.$top -classdebug -uvmcontrol=all -cover -sv_seed random
    }

    if {[lsearch -exact $args -coverage] >= 0} {
        # Switch layout to simulate if -cover does not exist
        layout load Coverage
        # Save coverage db on exit
        coverage save $top.ucdb -onexit -du [lindex $mod 0]
    } else {
        layout load Simulate
    }

    # Add all waves
    if {[lsearch -exact $args -wave_file] >= 0} {
        run 0
        do wave.do
    } elseif {[lsearch -exact $args -no_wave] < 0} {
        add wave /$top/$interface/*
    }

    # Run simulation
    radix unsigned
    do exclude.do
    run -all

    if {([lsearch -exact $args -report] >= 0) && ([lsearch -exact $args -coverage] >= 0)} {
        # quit simulation and generate coverage report
        coverage report -assert -detail -output assertion_report.txt
        coverage report -detail -cvg -directive -comments -output fcover_report.txt {}
        quit -sim
        vcover report $top.ucdb -details -annotate -all -output ccover_report.txt
    }
}

start -coverage -wave_file

