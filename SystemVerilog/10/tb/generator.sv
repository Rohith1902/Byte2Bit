import transaction_pkg::*;

class generator;

    mailbox #(transaction) gen2drv;

    
    int count = 10;
    transaction tr;

    function new(mailbox #(transaction) gen2drv);
        this.gen2drv = gen2drv;
    endfunction

    task run();
        repeat(count) begin
            tr = new();
            if(tr.randomize()) begin
                $display("GENERATION : Generating Transaction");
                tr.display();
                gen2drv.put(tr);
            end
            else begin
                $error("Randomization Failed");
            end

        end
    endtask

endclass