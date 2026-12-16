module fifo (
  input  wire       clk,
  input  wire       rst_n,
  input  wire       wr_en,
  input  wire [7:0] din,
  input  wire       rd_en,
  output reg  [7:0] dout,
  output wire       full,
  output wire       empty
);

  reg [7:0] mem [0:7];
  reg [3:0] head;
  reg [3:0] tail;

  assign empty = (head == tail);
  assign full  = (head[2:0] == tail[2:0]) && (head[3] != tail[3]);

  always @(posedge clk) begin
    if (!rst_n) begin
      head <= 4'd0;
    end else if (wr_en && !full) begin
      mem[head[2:0]] <= din;
      head           <= head + 4'd1;
    end
  end

  always @(posedge clk) begin
    if (!rst_n) begin
      tail <= 4'd0;
      dout <= 8'd0;
    end else if (rd_en && !empty) begin
      dout <= mem[tail[2:0]];
      tail <= tail + 4'd1;
    end
  end

endmodule