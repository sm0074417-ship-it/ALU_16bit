`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 11:06:46 PM
// Design Name: 
// Module Name: ALU_16bit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module ALU_16bit (
input  wire              clk,
input  wire  [15:0]      A,B,
input  wire  [3:0]       ALU_FUN,  
output reg               Carry_Flag,
output reg               Arith_flag,
output reg               Logic_flag,
output reg               CMP_flag,
output reg               Shift_flag,
output reg   [15:0]      ALU_OUT 

);

reg [15:0] ALU_OUT_Com;

always@(posedge clk )
 begin 
    ALU_OUT<=ALU_OUT_Com;
 end



always@(*)
  begin  
  
  Carry_Flag=1'b0;
  Arith_flag=1'b0;
  Logic_flag=1'b0;
  Shift_flag=1'b0;
  CMP_flag=1'b0;
  ALU_OUT_Com=16'b0;
    case(ALU_FUN)
	 4'b0000:begin {Carry_Flag,ALU_OUT_Com}=A+B;
	                Arith_flag=1'b1;
			 end 
	 4'b0001:begin {Carry_Flag,ALU_OUT_Com}=A-B;
	                Arith_flag=1'b1;
			 end 
	 4'b0010:begin ALU_OUT_Com=A*B;
	               Arith_flag=1'b1;
		     end 
	 4'b0011:begin ALU_OUT_Com=A/B;
	               Arith_flag=1'b1;
		     end 
	 4'b0100:begin  ALU_OUT_Com=A&B;
                    Logic_flag=1'b1;	      
		       end
	 4'b0101:begin  ALU_OUT_Com=A|B;
                    Logic_flag=1'b1;	      
		       end
	 4'b0110:begin  ALU_OUT_Com=~(A&B);
                    Logic_flag=1'b1;	      
		       end
	 4'b0111:begin  ALU_OUT_Com=~(A|B);
                    Logic_flag=1'b1;	      
		       end
	 4'b1000:begin  ALU_OUT_Com=A^B;
                    Logic_flag=1'b1;	      
		       end
	 4'b1001:begin  ALU_OUT_Com=(A~^B);
                    Logic_flag=1'b1;	      
		       end
	4'b1010:begin 
	         CMP_flag=1'b1;
			  if(A==B)
	            ALU_OUT_Com=16'b1;
			  else    
			    ALU_OUT_Com=16'b0;
			end
	4'b1011:begin 
	         CMP_flag=1'b1;
			  if(A>B)
	            ALU_OUT_Com=16'b1;
			  else    
			    ALU_OUT=16'b0;
			end
	4'b1100:begin 
	         CMP_flag=1'b1;
			  if(A<B)
	            ALU_OUT_Com=16'b1;
			  else    
			    ALU_OUT_Com=16'b0;
			end
	4'b1101:begin ALU_OUT_Com= A>>1;
	               Shift_flag=1'b1;
			end 
	4'b1101:begin  ALU_OUT_Com= A>>1;
	               Shift_flag=1'b1;
			end 
    default:begin
  Carry_Flag=1'b0;
  Arith_flag=1'b0;
  Logic_flag=1'b0;
  Shift_flag=1'b0;
  CMP_flag=1'b0;
  ALU_OUT_Com=16'b0;

            end	
	
	endcase 
  
  
  end

  
endmodule