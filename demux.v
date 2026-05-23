module demux1to4 (
    input  wire       i,
    input  wire [1:0] sel,
    output reg        y0, y1, y2, y3);
 
    always @(*) begin
        {y0, y1, y2, y3} = 4'b0000;
 
        case (sel)
            2'b00: y0 = i;
            2'b01: y1 = i;
            2'b10: y2 = i;
            2'b11: y3 = i;
            default: {y0, y1, y2, y3} = 4'bxxxx;
        endcase
    end
 
endmodule