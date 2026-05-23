module demux1to4_tb;
 
    wire       y0, y1, y2, y3;
    reg  [1:0] sel;
    reg        i;
    reg        j;
 
    demux1to4 inst(i, sel,y0, y1, y2, y3);
 
    initial begin
        j = 0;
        forever #10 j = ~j;
    end
 
    initial begin
        $monitor($time, " i=%b sel=%b -> y0=%b y1=%b y2=%b y3=%b",
                  i, sel, y0, y1, y2, y3);
 
        //Prueba con i = 1
        i = 1;
 
        #5  sel = 2'b00;
        #20 sel = 2'b01;
        #20 sel = 2'b10;
        #20 sel = 2'b11;
 
        //Prueba con i = 0
        #20 i = 0;
        #5  sel = 2'b00;
        #20 sel = 2'b01;
        #20 sel = 2'b10;
        #20 sel = 2'b11;
 
        #300 $finish;
    end
 
endmodule