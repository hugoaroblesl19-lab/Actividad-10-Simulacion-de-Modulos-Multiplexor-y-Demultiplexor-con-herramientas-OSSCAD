module mux4to1_tb;
 
    wire       y;
    reg  [1:0] sel;
    reg        i0, i1, i2, i3;
    reg        i;
 
    mux4to1 inst(i0, i1, i2, i3, sel, y);
 
    initial begin       
        i = 0;
        forever #10 i = ~i;
    end
 
    initial begin
        $monitor($time, " sel=%b i0=%b i1=%b i2=%b i3=%b -> y=%b",
                  sel, i0, i1, i2, i3, y);
 
        i0 = 0; i1 = 1; i2 = 0; i3 = 1;
 
        #5  sel = 2'b00;
        #20 sel = 2'b01;
        #20 sel = 2'b10;
        #20 sel = 2'b11;
 
        #20 i0 = 1; i1 = 0; i2 = 1; i3 = 0;
        #5  sel = 2'b00;
        #20 sel = 2'b01;
        #20 sel = 2'b10;
        #20 sel = 2'b11;
 
        #300 $finish;
    end
 
endmodule