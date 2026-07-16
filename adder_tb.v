module adder_tb;
reg a;
reg b;
wire sum;

adder dut(.a(a), .b(b), .sum(sum));

initial begin
a=0; b=0; #10;
a=0; b=1; #10;
a=1; b=0; #10;
a=1; b=1; #10;
$finish;
end
initial $monitor("time=%t, a=%d, b=%d, sum=%d",$time,a,b,sum);
endmodule
