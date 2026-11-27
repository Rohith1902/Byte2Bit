`timescale 1ns/1ps



//============================================================
// TESTBENCH NAME : spi_tb
// DESIGN          : SPI Master Controller
// AUTHOR          : Design Verification Engineer
// DESCRIPTION     : Self-checking verification environment
//
// VERIFICATION PLAN:
// 1. Reset verification
// 2. Basic SPI transaction
// 3. MOSI data verification
// 4. MISO data verification
// 5. SPI clock verification
// 6. Chip select verification
// 7. BUSY and DONE verification
// 8. Back-to-back transactions
// 9. Invalid/ignored start conditions
// 10. Corner-case testing
// 11. Randomized testing
// 12. Functional coverage
//============================================================







module tb_spi();


    parameter int CLK_PERIOD = 10;
    parameter int CLK_DIV = 4; 

    logic clk;
    logic rst_n;
    logic miso;
    logic start;
    logic [7:0] tx_data;
    logic [7:0] rx_data;
    logic sclk;
    logic mosi;
    logic cs_n;
    logic busy;
    logic done;

    int unsigned pass;
    int unsigned fail;

    spi #(
        .CLK_DIV(CLK_DIV)
    )dut(
        .clk(clk),
        .rst_n(rst_n),
        .miso(miso),
        .start(start),
        .tx_data(tx_data),
        .rx_data(rx_data),
        .sclk(sclk),
        .mosi(mosi),
        .cs_n(cs_n),
        .busy(busy),
        .done(done)
    );


    task automatic reset_dut();
        rst_n = 1'b0;

        repeat(5) @(negedge clk);

        if(
            sclk !== 1'b0 ||
            mosi !== 1'b0 ||
            cs_n !== 1'b1 ||
            busy !== 1'b0 ||
            done !== 1'b0 
        )begin
            $display("RESET FAILED at time %0t",$time);
            fail = fail + 1;
        end
        else begin
            $display("RESET SUCCESS at time %0t",$time);
            pass = pass + 1;
        end

        repeat(5) @(negedge clk);
        rst_n =1'b1;
    endtask


    task automatic spi_transaction(input logic [7:0] data);
        tx_data = data;

        @(negedge clk);
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;

        fork
            begin
                wait(busy == 1'b1);
            end
            begin
                repeat(20) @(posedge clk);
                $display("TIMEOUT: BUSY was never asserted");
                fail++;
            end
            
                
            
        join_any
        disable fork;
        
        if(cs_n !== 1'b0)begin
            $display("FAIL : CS is not asserted");
            fail++;
        end
        else begin
            $display("SUCCESS : CS is asserted");
            pass++;
        end
        wait(done == 1'b0);

        if (busy !== 1'b0 || cs_n !== 1'b1) begin
            $display("FAIL: Transaction completion error");
            fail++;
        end
        else begin
            $display("SUCCESS: Transaction completed");
            pass++;
        end
    endtask

    
    initial begin
        clk = 1'b0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end



    initial begin

    //CLOCK GENERATION
    
    
        
    //INITILIZATION

    clk =1'b0;
    rst_n = 1'b1;
    start = 1'b0;
    miso = 1'b0;
    tx_data = 8'h00;

    pass = 0;
    fail = 0;

        
    reset_dut();
    spi_transaction(8'b10100011);


    //SCOREBOARD

    $display("Pass : %0d",pass);
    $display("Fail : %0d",fail);
    $finish;


    end

endmodule





