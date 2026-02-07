module ifu( 
  input clk, 
  input rst, 
  input en, 
  output reg [31:0]pc 
); 
   
  always@(posedge clk or posedge rst) 
    begin 
      if (rst) 
          pc<=32'd0; 
      else if(en) 
      begin 
        pc<=pc+32'd4; 
      end 
    end 
endmodule 