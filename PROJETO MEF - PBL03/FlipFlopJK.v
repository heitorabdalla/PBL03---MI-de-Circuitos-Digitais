module FlipFlopJK(
    input wire CLK,      
    input wire J,       
    input wire K,        
    input wire PRE,      
    input wire CLR,
    output reg Q,       
    output reg Q_BAR   
);

  always @(posedge CLK or posedge PRE or posedge CLR) begin
    if (PRE == 1'b1) begin
      Q <= 1'b1;
      Q_BAR <= 1'b0;
    end else if (CLR == 1'b1) begin
      Q <= 1'b0;
      Q_BAR <= 1'b1;
    end else begin
      // Normal JK flip-flop operation on the rising edge of the clocK
      case ({J, K})
        2'b00: begin // No change
          Q <= Q;
          Q_BAR <= Q_BAR;
        end
        2'b01: begin // Reset
          Q <= 1'b0;
          Q_BAR <= 1'b1;
        end
        2'b10: begin // Set
          Q <= 1'b1;
          Q_BAR <= 1'b0;
        end
        2'b11: begin // Toggle
          Q <= ~Q;
          Q_BAR <= ~Q_BAR;
        end
      endcase
    end
  end

endmodule
