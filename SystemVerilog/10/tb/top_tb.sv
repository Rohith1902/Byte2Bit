module top_tb;

    bit clk;

    always #5 clk = ~clk;

    counter_if intf(clk);

    updown DUT(
        .clk(clk),
        .reset(intf.reset),
        .updown_c(intf.updown_c),
        .enable(intf.enable),
        .count(intf.count)
    );

    


   initial begin

        test t;

        t = new(intf);

        t.run();

        $finish;

    end


    initial begin

        $dumpfile("dump.vcd");
        $dumpvars(0,top_tb);
    end

    initial begin
        #500;
        $finish;
    end

endmodule

