`timescale 1ns/1ns;
module tb_cordicparam_v2;

parameter real parClock = 100_000_000; // Hz 
localparam realtime parPeriod = 1/parClock * 1_000_000_000;
parameter real parSignal = 2_000_000; // Hz 
localparam real parFsFd = parSignal / parClock;

longint parWidthAngle = 2**32;
real step_r = parWidthAngle * parFsFd;
int step_i = step_r;

logic [31:0] step;
logic clk;
wire [15:0] X1, Y1;
logic [15:0] level;
logic on1;

defparam CordicParam_1.DAT_W = 16;
defparam CordicParam_1.ACC_W = 32;
defparam CordicParam_1.NUM_I = 16;
defparam CordicParam_1.PERF = 0;
CordicParam_v2 CordicParam_1 (
    .clk (clk),
    .on (/*1'b1*/on1),
    .step (step),
    .level (level),
    .X (X1), .Y (Y1)
);

wire [15:0] X2, Y2;
logic on2;
defparam CordicParam_2.DAT_W = 16;
defparam CordicParam_2.ACC_W = 32;
defparam CordicParam_2.NUM_I = 16;
defparam CordicParam_2.PERF = 1;
CordicParam_v2 CordicParam_2 (
    .clk (clk),
    .on (/*1'b1*/on2),
    .step (step),
    .level (level),
    .X (X2), .Y (Y2)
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
    on1 = 0; on2 = 0;
    level = 16'd39780;
    repeat (10) @(posedge clk); 
    on2 = 1;
    repeat (17) @(posedge clk); 
    on1 = 1;
    #50_000;
    $stop;$stop;$stop;
end

logic sav;

initial
begin
    sav = 0;
    data = $fopen("data_cordicparam_v2.txt","w");
    repeat (100) @(posedge clk);
    sav = 1;
    repeat (4096) @(posedge clk);
    sav = 0;
    repeat (100) @(posedge clk);
    $fclose(data);
end

always_ff @(posedge clk)
    if (sav) begin
        $fwrite(data,"%d\n",$signed(X2));
    end

endmodule