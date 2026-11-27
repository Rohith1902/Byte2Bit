import transaction_pkg::*;


class driver;

    virtual counter_if vif;

    mailbox #(transaction) gen2drv;
    transaction tr;
    //constructor

    function new(virtual counter_if vif,
                mailbox #(transaction) gen2drv);
        this.vif = vif;
        this.gen2drv = gen2drv;
    endfunction

    task run();

        vif.reset = 0;
        vif.enable = 0;
        vif.updown_c = 0;

        repeat(2) @(posedge vif.clk);

        vif.reset = 1;

        forever begin

            gen2drv.get(tr);
            @(negedge vif.clk);

            vif.reset <= tr.reset;
            vif.enable <= tr.enable;
            vif.updown_c <= tr.updown_c;
            
            $display("DRIVER : Driving transaction");

          
        end

    endtask

endclass
