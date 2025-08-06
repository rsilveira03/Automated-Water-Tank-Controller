module Reservior(r,clk,p,count);   
	input r,clk;   
	input [3:0] count;   
	output p;   
	reg p;   

	always@(posedge clk) begin   
		if(r==1) begin   
			if(count==10)   
				p<=0;   
			else if(count<=2)   
				p<=1;   
			else if(count>2&&count!=10)   
				p<=p;   
		end
   
		else if(r==0)   
			p<=0;   
	end   
endmodule
   
