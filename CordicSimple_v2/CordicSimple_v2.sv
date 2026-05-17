module CordicSimple_v2 (
	input clk,
	input on,
	input [31:0] step,
	input [15:0] level,
	output logic [15:0] X,
	output logic [15:0] Y
);

///// DESCRIPTIONs /////

logic [31:0] acc;
logic [15:0] ang [0:16];

wire [1:0] quad = acc[31:30];

logic signed [16:0] X0, Y0;

logic signed [16:0] Xs [0:16];
logic signed [16:0] Ys [0:16];
logic signed [17:0] Zs [0:16];
wire signed [17:0] As [0:16];

///// ASSIGNMENTs /////

assign As[0]  = {2'h0,ang[0]};
assign As[1]  = {2'h0,ang[1]};
assign As[2]  = {2'h0,ang[2]};
assign As[3]  = {2'h0,ang[3]};
assign As[4]  = {2'h0,ang[4]};
assign As[5]  = {2'h0,ang[5]};
assign As[6]  = {2'h0,ang[6]};
assign As[7]  = {2'h0,ang[7]};
assign As[8]  = {2'h0,ang[8]};
assign As[9]  = {2'h0,ang[9]};
assign As[10] = {2'h0,ang[10]};
assign As[11] = {2'h0,ang[11]};
assign As[12] = {2'h0,ang[12]};
assign As[13] = {2'h0,ang[13]};
assign As[14] = {2'h0,ang[14]};
assign As[15] = {2'h0,ang[15]};
assign As[16] = {2'h0,ang[16]};

initial
begin
	acc = '0;
	for(int i=0; i<17; i++) begin
		Zs[i] = '0;
		ang[i] = '0;
	end
end

///// BODY /////

always @ (posedge clk)
begin : acc_incr
	if (on) acc <= acc + step;
	else acc <= '0;
end

always @ (posedge clk)
begin : ang_pipe
	ang[0] <= acc[29:14];	
	for(int i=0; i<16; i++) 
		ang[i+1] <= ang[i];
end		

always @ (posedge clk)
begin : quarter
	if(quad == 2'b00) begin
		X0 <= level;
		Y0 <= '0; end
	else if(quad == 2'b01) begin
		X0 <= '0;
		Y0 <= level; end
	else if(quad == 2'b10) begin
		X0 <= ~level;
		Y0 <= '0; end
	else begin
		X0 <= '0;
		Y0 <= ~level; end
end

always @ (posedge clk)
begin : iter_0
	Zs[0] <= 18'h08000;
	Xs[0] <= X0 - Y0;
	Ys[0] <= Y0 + X0;
end

always @ (posedge clk)
begin : iter_1
	if(As[1] < Zs[0]) begin
		Zs[1] <= Zs[0] - 18'h04b90;
		Xs[1] <= Xs[0] + (Ys[0] >>> 1);
		Ys[1] <= Ys[0] - (Xs[0] >>> 1); end
	else begin
		Zs[1] <= Zs[0] + 18'h04b90;
		Xs[1] <= Xs[0] - (Ys[0] >>> 1);
		Ys[1] <= Ys[0] + (Xs[0] >>> 1); end
end

always @ (posedge clk)
begin : iter_2
	if(As[2] < Zs[1]) begin
		Zs[2] <= Zs[1] - 18'h027ed;
		Xs[2] <= Xs[1] + (Ys[1] >>> 2);
		Ys[2] <= Ys[1] - (Xs[1] >>> 2); end
	else begin
		Zs[2] <= Zs[1] + 18'h027ed;
		Xs[2] <= Xs[1] - (Ys[1] >>> 2);
		Ys[2] <= Ys[1] + (Xs[1] >>> 2); end
end

always @ (posedge clk)
begin : iter_3
	if(As[3] < Zs[2]) begin
		Zs[3] <= Zs[2] - 18'h01444;
		Xs[3] <= Xs[2] + (Ys[2] >>> 3);
		Ys[3] <= Ys[2] - (Xs[2] >>> 3); end
	else begin
		Zs[3] <= Zs[2] + 18'h01444;
		Xs[3] <= Xs[2] - (Ys[2] >>> 3);
		Ys[3] <= Ys[2] + (Xs[2] >>> 3); end
end

always @ (posedge clk)
begin : iter_4
	if(As[4] < Zs[3]) begin
		Zs[4] <= Zs[3] - 18'h00a2c;
		Xs[4] <= Xs[3] + (Ys[3] >>> 4);
		Ys[4] <= Ys[3] - (Xs[3] >>> 4); end
	else begin
		Zs[4] <= Zs[3] + 18'h00a2c;
		Xs[4] <= Xs[3] - (Ys[3] >>> 4);
		Ys[4] <= Ys[3] + (Xs[3] >>> 4); end
end

always @ (posedge clk)
begin : iter_5
	if(As[5] < Zs[4]) begin
		Zs[5] <= Zs[4] - 18'h00517;
		Xs[5] <= Xs[4] + (Ys[4] >>> 5);
		Ys[5] <= Ys[4] - (Xs[4] >>> 5); end
	else begin
		Zs[5] <= Zs[4] + 18'h00517;
		Xs[5] <= Xs[4] - (Ys[4] >>> 5);
		Ys[5] <= Ys[4] + (Xs[4] >>> 5); end
end

always @ (posedge clk)
begin : iter_6
	if(As[6] < Zs[5]) begin
		Zs[6] <= Zs[5] - 18'h0028c;
		Xs[6] <= Xs[5] + (Ys[5] >>> 6);
		Ys[6] <= Ys[5] - (Xs[5] >>> 6); end
	else begin
		Zs[6] <= Zs[5] + 18'h0028c;
		Xs[6] <= Xs[5] - (Ys[5] >>> 6);
		Ys[6] <= Ys[5] + (Xs[5] >>> 6); end
end

always @ (posedge clk)
begin : iter_7
	if(As[7] < Zs[6]) begin
		Zs[7] <= Zs[6] - 18'h00146;
		Xs[7] <= Xs[6] + (Ys[6] >>> 7);
		Ys[7] <= Ys[6] - (Xs[6] >>> 7); end
	else begin
		Zs[7] <= Zs[6] + 18'h00146;
		Xs[7] <= Xs[6] - (Ys[6] >>> 7);
		Ys[7] <= Ys[6] + (Xs[6] >>> 7); end
end

always @ (posedge clk)
begin : iter_8
	if(As[8] < Zs[7]) begin
		Zs[8] <= Zs[7] - 18'h000a3;
		Xs[8] <= Xs[7] + (Ys[7] >>> 8);
		Ys[8] <= Ys[7] - (Xs[7] >>> 8); end
	else begin
		Zs[8] <= Zs[7] + 18'h000a3;
		Xs[8] <= Xs[7] - (Ys[7] >>> 8);
		Ys[8] <= Ys[7] + (Xs[7] >>> 8); end
end

always @ (posedge clk)
begin : iter_9
	if(As[9] < Zs[8]) begin
		Zs[9] <= Zs[8] - 18'h00051;
		Xs[9] <= Xs[8] + (Ys[8] >>> 9);
		Ys[9] <= Ys[8] - (Xs[8] >>> 9); end
	else begin
		Zs[9] <= Zs[8] + 18'h00051;
		Xs[9] <= Xs[8] - (Ys[8] >>> 9);
		Ys[9] <= Ys[8] + (Xs[8] >>> 9); end
end

always @ (posedge clk)
begin : iter_10
	if(As[10] < Zs[9]) begin
		Zs[10] <= Zs[9] - 18'h00029;
		Xs[10] <= Xs[9] + (Ys[9] >>> 10);
		Ys[10] <= Ys[9] - (Xs[9] >>> 10); end
	else begin
		Zs[10] <= Zs[9] + 18'h00029;
		Xs[10] <= Xs[9] - (Ys[9] >>> 10);
		Ys[10] <= Ys[9] + (Xs[9] >>> 10); end
end
always @ (posedge clk)
begin : iter_11
	if(As[11] < Zs[10]) begin
		Zs[11] <= Zs[10] - 18'h00014;
		Xs[11] <= Xs[10] + (Ys[10] >>> 11);
		Ys[11] <= Ys[10] - (Xs[10] >>> 11); end
	else begin
		Zs[11] <= Zs[10] + 18'h00014;
		Xs[11] <= Xs[10] - (Ys[10] >>> 11);
		Ys[11] <= Ys[10] + (Xs[10] >>> 11); end
end

always @ (posedge clk)
begin : iter_12
	if(As[12] < Zs[11]) begin
		Zs[12] <= Zs[11] - 18'h0000a;
		Xs[12] <= Xs[11] + (Ys[11] >>> 12);
		Ys[12] <= Ys[11] - (Xs[11] >>> 12); end
	else begin
		Zs[12] <= Zs[11] + 18'h0000a;
		Xs[12] <= Xs[11] - (Ys[11] >>> 12);
		Ys[12] <= Ys[11] + (Xs[11] >>> 12); end
end

always @ (posedge clk)
begin : iter_13
	if(As[13] < Zs[12]) begin
		Zs[13] <= Zs[12] - 18'h00005;
		Xs[13] <= Xs[12] + (Ys[12] >>> 13);
		Ys[13] <= Ys[12] - (Xs[12] >>> 13); end
	else begin
		Zs[13] <= Zs[12] + 18'h00005;
		Xs[13] <= Xs[12] - (Ys[12] >>> 13);
		Ys[13] <= Ys[12] + (Xs[12] >>> 13); end
end

always @ (posedge clk)
begin : iter_14
	if(As[14] < Zs[13]) begin
		Zs[14] <= Zs[13] - 18'h00003;
		Xs[14] <= Xs[13] + (Ys[13] >>> 14);
		Ys[14] <= Ys[13] - (Xs[13] >>> 14); end
	else begin
		Zs[14] <= Zs[13] + 18'h00003;
		Xs[14] <= Xs[13] - (Ys[13] >>> 14);
		Ys[14] <= Ys[13] + (Xs[13] >>> 14); end
end

always @ (posedge clk)
begin : iter_15
	if(As[15] < Zs[14]) begin
		Zs[15] <= Zs[14] - 18'h00001;
		Xs[15] <= Xs[14] + (Ys[14] >>> 15);
		Ys[15] <= Ys[14] - (Xs[14] >>> 15); end
	else begin
		Zs[15] <= Zs[14] + 18'h00001;
		Xs[15] <= Xs[14] - (Ys[14] >>> 15);
		Ys[15] <= Ys[14] + (Xs[14] >>> 15); end
end

always @ (posedge clk)
begin : iter_16
	if(As[16] < Zs[15]) begin
		Xs[16] <= Xs[15] + (Ys[15] >>> 16);
		Ys[16] <= Ys[15] - (Xs[15] >>> 16); end
	else begin
		Xs[16] <= Xs[15] - (Ys[15] >>> 16);
		Ys[16] <= Ys[15] + (Xs[15] >>> 16); end
end

always @ (posedge clk)
begin : data
	X <= Xs[16][16:1] + Xs[16][0];
	Y <= Ys[16][16:1] + Ys[16][0];
end

endmodule