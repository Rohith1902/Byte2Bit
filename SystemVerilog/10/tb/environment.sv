import transaction_pkg::*;
import coverage_pkg::*;

class environment;

    virtual counter_if vif;
    mailbox #(transaction) gen2drv;
    mailbox #(transaction) mon2scb;

    generator gen;
    driver drv;
    monitor mon;
    scoreboard scb;
    coverage cov;

    function new(virtual counter_if vif);
        this.vif = vif;

        gen2drv = new();
        mon2scb = new();
        cov = new();
        gen = new(gen2drv);
        drn = new(vif,gen2drv);
        mon = new(vif,mon2scb);
        scb = new(mon2scb,cov);
        
    endfunction

    function void build();
        $display("ENVIRONMENT : Build completed");
    endfunction

    task run();
        $display("ENVIRONMENT : Simulation Started");
        fork
            gen.run();
            drv.run();
            mon.run();
            scb.run();
        join_none
    endtask

    function void report();
        cov.report();
        $display("ENVIRONMENT : Simulation completed");

    endfunction

endclass