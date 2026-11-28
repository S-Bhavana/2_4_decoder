`timescale 1ns/1ps
module decoder_tb ;

reg A, B;
wire Y0, Y1, Y2, Y3;

decoder uut(
    .A(A),
    .B(B),
    .Y0(Y0),
    .Y1(Y1),
    .Y2(Y2),
    .Y3(Y3)
);

initial begin

    $dumpfile("simulation/decoder.vcd");
    $dumpvars(0, decoder_tb);

    $monitor("A=%b B=%b | Y0=%b Y1=%b Y2=%b Y3=%b", A, B, Y0, Y1, Y2, Y3);

    for(i=0; i<4; i=i+1) begin 
    A=i/2;
    B=i%2;

    #1;

if ({Y0,Y1,Y2,Y3} === (4'b1000 >> i))
    $display("TEST %0d: PASS", i+1);
else
    $display("TEST %0d: FAIL", i+1);

    

    $finish;

end
endmodule