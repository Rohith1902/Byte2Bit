interface counter(input logic clk);
    logic reset;
    logic updown_c;
    logic enable;
    logic [3:0] count;

    clocking driver_cb @(posedge clk);
        default input #1step output #0;

        output reset;
        output updown_c;
        output enable;

        input count;
    endclocking

    clocking monitor_cb @(posedge clk);
        default input #1step;

        input reset;
        input updown_c;
        input enable;
        input count;
    endclocking

    modport DRIVER(
        clocking driver_cb,
        input clk
    );

    modport MONITOR(
        clocking monitor_cb,
        input clk
    );

    modport DUT(
        input clk,
        input reset,
        input updown_c,
        input enable,
        output count
    );


endinterface