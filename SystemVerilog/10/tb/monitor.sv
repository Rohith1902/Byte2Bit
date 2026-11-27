import transaction_pkg::*;


class monitor;

    virtual counter_if vif;

    mailbox #(transaction) mon2scb;

    function new(
        virtual counter_if vif,
        mailbox #(transaction) mon2scb
    );
        this.vif = vif;
        this.mon2scb = mon2scb;
    endfunction


    task run();

        transaction tr;

        forever begin
            @(vif.monitor_cb);

                tr.reset = vif.monitor_cb.reset;
                tr.enable = vif.monitor_cb.enable;
                tr.updown_c = vif.monitor_cb.updown_c;
                tr.count = vif.monitor_cb.count;

                $display("MONITOR : Reset = %0b   |   Enable = %0b   |   UpDown = %0b   |   count = %0b",
                        tr.reset,tr.enable,tr.updown_c,
                        vif.monitor_cb.count);
                $display("MONITOR : Count = %0d",tr.count);


        end

    endtask

endclass