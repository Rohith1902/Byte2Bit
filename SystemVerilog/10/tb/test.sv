class test;

    virtual counter_if vif;

    environment env;

    function new(virtual counter_if vif);
        this.vif = vif;
        env = new(vif);

    endfunction

    task run();

        $display("TEST : Started");

        env.build();
        env.run();

        #500;

        env.report;

        $display("TEST : completed");

    endtask

endclass