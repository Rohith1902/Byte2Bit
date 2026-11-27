import transaction_pkg::*;
import coverage_pkg::*;

class scoreboard;

    mailbox #(transaction) mon2scb;
    transaction tr;
    coverage cov;

    logic [3:0] expected_count;

    function new(
        mailbox #(transaction) mon2scb,
        coverage cov
    );
        this.mon2scb = mon2scb;
        this.cov = cov;
        expected_count = 0;
    endfunction


    task run();
        transaction tr;

        forever begin
            mon2scb.get(tr);

            if(expected_count === tr.count) begin
                 $display("SCOREBOARD: PASS | Expected=%0d Actual=%0d",
                          expected_count, tr.count);
            end
            else begin
                 $error("SCOREBOARD: FAIL | Expected=%0d Actual=%0d",
                        expected_count, tr.count);
            end

            if(!tr.reset)
                expected_count = 0;
            else if(tr.enable) begin
                if(tr.updown_c)
                     expected_count = expected_count + 1;
                else
                     expected_count = expected_count - 1;
            end
            cov.sample(
                tr.reset,
                tr.enable,
                tr.updown_c,
                tr.count
            );
            end
    endtask

endclass
        





