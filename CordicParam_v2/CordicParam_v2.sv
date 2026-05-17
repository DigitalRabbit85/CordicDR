module CordicParam_v2
#(
	parameter int DAT_W = 16,
	parameter int ACC_W = 32,
	parameter int NUM_I = 16,
	parameter bit PERF = 0 	//1 = yes, 0 = no
)
(

input clk,
input on,
input [ACC_W-1:0] step,
input [DAT_W-1:0] level,
output logic [DAT_W-1:0] X,
output logic [DAT_W-1:0] Y

);

//

logic [ACC_W-1:0] acc;
logic [DAT_W-1:0] ang [0:NUM_I];
logic [DAT_W-1:0] ang_buf [0:NUM_I];

wire [1:0] quad = acc[ACC_W-1:ACC_W-2];

logic signed [DAT_W:0] X0, Y0;

logic signed [DAT_W:0] Xs [0:NUM_I];
logic signed [DAT_W:0] Ys [0:NUM_I];
logic signed [DAT_W+1:0] Zs [0:NUM_I];
wire signed [DAT_W+1:0] As [0:NUM_I];

logic signed [DAT_W:0] Xs_p[0:NUM_I];
logic signed [DAT_W:0] Xs_n [0:NUM_I];
logic signed [DAT_W:0] Ys_p[0:NUM_I];
logic signed [DAT_W:0] Ys_n [0:NUM_I];
logic signed [DAT_W+1:0] Zs_p [0:NUM_I];
logic signed [DAT_W+1:0] Zs_n [0:NUM_I];
logic signed [DAT_W+1:0] Zs_buf [0:NUM_I];


 ///// ASSIGNMENTs /////

generate
	genvar i;
	for (i = 0; i < NUM_I; i = i + 1) begin : assin_ang
		assign As[i] = {2'b00,ang[i]};
	end
endgenerate

initial
begin
	acc = '0;
	for(int i=0; i<NUM_I; i++) begin
		Zs[i] = '0;
		ang[i] = '0;
	end
end

localparam logic [31:0] parMax = 2**(DAT_W-1);
localparam logic [31:0] atan45 = 0.78539816 * parMax;
localparam logic [31:0] atan[26] = '{
	0.46364761 * parMax,
	0.24497866 * parMax,
	0.12435499 * parMax,
	0.06241881 * parMax,
	0.03123983 * parMax,
	0.01562373 * parMax,
	0.00781234 * parMax,
	0.00390623 * parMax,
	0.00195312 * parMax,
	0.00097656 * parMax,
	0.00048828 * parMax,
	0.00024414 * parMax,
	0.00012207 * parMax,
	0.00006103 * parMax,
	0.00003051 * parMax,
	0.00001526 * parMax,
	0.00000763 * parMax,
	0.00000381 * parMax,
	0.00000197 * parMax,
	0.00000095 * parMax,
	0.00000048 * parMax,
	0.00000024 * parMax,
	0.00000012 * parMax,
	0.00000006 * parMax,
	0.00000003 * parMax,
	0.00000001 * parMax
};

logic [DAT_W+1:0] Rot [0:NUM_I];

generate
	genvar k;
	for (i = 0; i < NUM_I-1; i = i + 1) begin : assin_rot
		assign Rot[i] = parMax * atan[i] / atan45;
	end
endgenerate

///// BODY /////

always @ (posedge clk)
begin : acc_incr
	if (on) acc <= acc + step;
	else acc <= '0;
end

generate
	if (!PERF)
		always @ (posedge clk)
		begin : ang_pipe
			ang[0] <= acc[ACC_W-3:ACC_W-DAT_W-2];	
			for(int i=0; i<NUM_I; i++) 
				ang[i+1] <= ang[i];
		end
	else
		always @ (posedge clk)
		begin : ang_pipe
			ang_buf[0] <= acc[ACC_W-3:ACC_W-DAT_W-2];	
			for(int i=0; i<NUM_I; i++) begin
				ang[i] <= ang_buf[i];
				ang_buf[i+1] <= ang[i];
			end
			ang[NUM_I] <= ang_buf[NUM_I];
		end
endgenerate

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

//iteration 0

generate
	if (!PERF)
		always @ (posedge clk)
		begin : iter_0
			Zs[0] <= 1 << (DAT_W-1);
			Xs[0] <= X0 - Y0;
			Ys[0] <= Y0 + X0;
		end
	else
		always @ (posedge clk)
		begin : iter_0
			Xs_n[0] <= X0 - Y0;
			Ys_n[0] <= X0 + Y0;

			Zs[0] <= 1 << (DAT_W-1);
			Xs[0] <= Xs_n[0];
			Ys[0] <= Ys_n[0];
		end
endgenerate

//iteration 1 ... NUM_I-1

generate
	genvar j;
	for (j = 0; j < NUM_I-1; j = j + 1) begin : iter
		if (!PERF)
			always @ (posedge clk)
			begin : iter
				if(As[j+1] < Zs[j]) begin
					Zs[j+1] <= Zs[j] - Rot[j];
					Xs[j+1] <= Xs[j] + (Ys[j] >>> j+1);
					Ys[j+1] <= Ys[j] - (Xs[j] >>> j+1); end
				else begin
					Zs[j+1] <= Zs[j] + Rot[j];
					Xs[j+1] <= Xs[j] - (Ys[j] >>> j+1);
					Ys[j+1] <= Ys[j] + (Xs[j] >>> j+1); end
			end
		else 
			always @ (posedge clk)
			begin : iter
				Zs_p[j+1] <= Zs[j] - Rot[j];		
				Zs_n[j+1] <= Zs[j] + Rot[j];		
				Xs_p[j+1] <= Xs[j] + (Ys[j] >>> j+1);
				Ys_p[j+1] <= Ys[j] - (Xs[j] >>> j+1);
				Xs_n[j+1] <= Xs[j] - (Ys[j] >>> j+1);
				Ys_n[j+1] <= Ys[j] + (Xs[j] >>> j+1);
				Zs_buf[j+1] <= Zs[j];

				if(As[j+1] < Zs_buf[j+1]) begin
					Zs[j+1] <= Zs_p[j+1];
					Xs[j+1] <= Xs_p[j+1];
					Ys[j+1] <= Ys_p[j+1]; end 
				else begin
					Zs[j+1] <= Zs_n[j+1];
					Xs[j+1] <= Xs_n[j+1];
					Ys[j+1] <= Ys_n[j+1]; end
			end
	end
endgenerate

//last iteration

generate
	if (!PERF)
		always @ (posedge clk)
		begin : iter_last
			if(As[NUM_I] < Zs[NUM_I-1]) begin
				Xs[NUM_I] <= Xs[NUM_I-1] + (Ys[NUM_I-1] >>> NUM_I);
				Ys[NUM_I] <= Ys[NUM_I-1] - (Xs[NUM_I-1] >>> NUM_I); end
			else begin
				Xs[NUM_I] <= Xs[NUM_I-1] - (Ys[NUM_I-1] >>> NUM_I);
				Ys[NUM_I] <= Ys[NUM_I-1] + (Xs[NUM_I-1] >>> NUM_I); end
		end
	else
		always @ (posedge clk)
		begin : iter
			Xs_p[NUM_I] <= Xs[NUM_I-1] + (Ys[NUM_I-1] >>> NUM_I);
			Ys_p[NUM_I] <= Ys[NUM_I-1] - (Xs[NUM_I-1] >>> NUM_I);
			Xs_n[NUM_I] <= Xs[NUM_I-1] - (Ys[NUM_I-1] >>> NUM_I);
			Ys_n[NUM_I] <= Ys[NUM_I-1] + (Xs[NUM_I-1] >>> NUM_I);
			Zs_buf[NUM_I] <= Zs[NUM_I-1];

			if(As[NUM_I] < Zs_buf[NUM_I]) begin
				Xs[NUM_I] <= Xs_p[NUM_I];
				Ys[NUM_I] <= Ys_p[NUM_I]; end 
			else begin
				Xs[NUM_I] <= Xs_n[NUM_I];
				Ys[NUM_I] <= Ys_n[NUM_I]; end
		end
endgenerate

//

always @ (posedge clk)
begin : data
	X <= Xs[NUM_I][DAT_W:1] + Xs[NUM_I][0];
	Y <= Ys[NUM_I][DAT_W:1] + Ys[NUM_I][0];
end

endmodule