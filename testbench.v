`timescale 1ns/1ps
module testbench;
reg reset,enable,input_a,input_b;
wire out;
integer i;
integer invalid_input;

controller dut(reset,enable,input_a,input_b,out);

initial begin
$display("Reset Enable A B | Expected Observed");

for(i=0;i<16;i=i+1) begin
{reset,enable,input_a,input_b}=i;
#10;
$display("  %b      %b    %b %b |    %b        %b",
reset,enable,input_a,input_b,
(~reset & enable & input_a & input_b),out);
end

reset=0;
enable=1;
input_a=1;
input_b=1'bx;
#10;
$display("Missing input: Expected=x Observed=%b",out);

invalid_input=2;
if(invalid_input<0 || invalid_input>1)
$display("Invalid input: 2 Rejected");
else begin
input_b=invalid_input;
#10;
$display("Invalid input output=%b",out);
end

$finish;
end
endmodule