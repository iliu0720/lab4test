module calc_top(
    input  logic [9:0] SW,     
    input  logic [1:0] KEY,    
    output logic [9:0] LEDR,   
	 output logic [6:0] HEX5,   
    output logic [6:0] HEX4,   
    output logic [6:0] HEX3,   
    output logic [6:0] HEX2,   
    output logic [6:0] HEX1,   
    output logic [6:0] HEX0    
);

    
    logic [3:0] A, B;
    logic [4:0] SUM;
    assign LEDR = SW;
    assign HEX4 = 7'b1111111;  
    assign HEX2 = 7'b1111111;
    always_ff @(posedge KEY[1]) begin
        if (!KEY[0]) begin
            A <= 4'b0;
            B <= 4'b0;
        end else begin
            if (SW[9]) A <= SW[3:0];  
            if (SW[8]) B <= SW[3:0];  
        end
    end

    
    assign SUM = A + B;

    sevenseg segA   (.data(A),              .segments(HEX5));           
    sevenseg segB   (.data(B),              .segments(HEX3));           
    sevenseg segSUM0(.data(SUM[3:0]),       .segments(HEX0));           
    sevenseg segSUM1(.data({3'b000,SUM[4]}), .segments(HEX1));          
  

endmodule
