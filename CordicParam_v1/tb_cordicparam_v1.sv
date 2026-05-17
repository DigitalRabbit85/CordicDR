`timescale 1ns/1ns;
module tb_cordicparam_v1;

parameter real parClock = 100_000_000; // Hz 
localparam realtime parPeriod = 1/parClock * 1_000_000_000;
parameter real parSignal = 2_000_000; // Hz 
localparam real parFsFd = parSignal / parClock;

longint parWidthAngle = 2**32;
real step_r = parWidthAngle * parFsFd;
int step_i = step_r;

logic [31:0] step;
logic clk;
wire [15:0] X, Y;
logic [15:0] level;

defparam CordicParam_v1.DAT_W = 16;
defparam CordicParam_v1.ACC_W = 32;
defparam CordicParam_v1.NUM_I = 16;
CordicParam_v1 CordicParam_v1 (
    .clk (clk),
    .on (1'b1),
    .step (step),
    .level (level),
    .X (X), .Y (Y)
);

initial
begin
    clk = 0;
    forever #5 clk = !clk;
end

int data;

initial
begin
    step = step_i;    
    level = 16'd39780;
    #50_000;
    $stop;$stop;$stop;
end

logic sav;

initial
begin
    sav = 0;
    data = $fopen("data_cordicparam_v1.txt","w");
    repeat (100) @(posedge clk);
    sav = 1;
    repeat (4096) @(posedge clk);
    sav = 0;
    repeat (100) @(posedge clk);
    $fclose(data);
end

always_ff @(posedge clk)
    if (sav) begin
        $fwrite(data,"%d\n",$signed(X));
    end

endmodule