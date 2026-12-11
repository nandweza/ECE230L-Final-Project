module mux2 (
    input        sel,
    input  [5:0] in0,
    input  [5:0] in1,
    output [5:0] out
);
    assign out = sel ? in1 : in0;
endmodule
