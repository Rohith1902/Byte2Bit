
package coverage_pkg;


    class coverage;

        bit reset;
        bit enable;
        bit updown_c;
        logic [3:0] count;

        covergroup counter_cg;
            cp_reset : coverpoint reset;
            cp_enable : coverpoint enable;
            cp_updown_c : coverpoint updown_c;
            cp_count : coverpoint count;

            cross_control : cross cp_reset,cp_enable,cp_updown_c;

        endgroup

        function new();
            counter_cg = new();
        endfunction

        function void sample(
            bit reset,
            bit enable,
            bit updown_c,
            logic [3:0] count
        );
            this.reset = reset;
            this.enable = enable;
            this.updown_c = updown_c;
            this.count = count;

            counter_cg.sample();
        endfunction

        function void report();

            $display("REPORT : FUNCTIONAL COVERAGE : %0.2f%%",
                        counter_cg.get_coverage());
        
        endfunction

    endclass

endpackage
