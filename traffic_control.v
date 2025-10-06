module traffic_control(clk, rst, light);
input clk, rst;
output reg[2: 0] light;

reg[1: 0] state;
parameter s0=2'b00, s1=2'b01, s2=2'b10;
parameter red=3'b100, yellow=3'b110, green=3'b010;

always @(posedge clk or posedge rst) begin
if(rst) begin
    light <= red;
    state <= s0;
end
else begin case(state)
s0: begin
    light <= red;
    state <= s1;
    end
s1: begin
    light <= yellow;
    state <= s2;
    end
s2: begin
    light <= green;
    state <= s0;
    end
default: begin
    light <= red;
    state <= s0;
    end
endcase 
end
end
endmodule


