package transaction_pkg;

    class transaction;

        rand bit reset;
        rand bit enable;
        rand bit updown_c;
        logic [3:0] count;

        constraint reset_c{
            reset dist {0:= 1 , 1:= 90};
        }

        constraint enable_c{
            enable dist {0:= 1 , 1:= 90};
        }

        constraint updown_c_c{
            updown_c inside {0,1};
        }

        function void display();
            $display("Reset = %b  |  Enable = %b  |  UpDown = %b",
                        reset,enable,updown_c);
        endfunction

    endclass

endpackage