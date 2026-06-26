`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.06.2026 23:59:29
// Design Name: 
// Module Name: fsm_image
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


module fsm_image(
    input   wire    clk,
    input   wire    rst_n,
    
    input   wire    fsm_start,
    input   wire    dma_done, 
   
    output  reg     adcs_tx
    );  
    
    localparam IDLE = 2'b00;
    localparam INGEST_IMAGE = 2'b01;
    localparam IMAGE_MANIPULATE = 2'b10;
    localparam TRIGGER_ADCS = 2'b11;
    
    reg[1:0] current_state, next_state;
    
    // State register
    always@(posedge clk) begin
        if(!rst_n)
           current_state <= IDLE;
        else
          current_state <= next_state;
    end
    
    // State transition and output logic
    always@(*) begin
        adcs_tx = 1'b0;
        next_state = current_state;
        
        case (current_state)
            IDLE: begin
                if(fsm_start)   
                    next_state = INGEST_IMAGE;
                else
                    next_state = IDLE;
            end 
            
            INGEST_IMAGE : begin
                if(dma_done)
                    next_state=IMAGE_MANIPULATE;
            end
            
            IMAGE_MANIPULATE : begin
                next_state=TRIGGER_ADCS;
            end
            
            TRIGGER_ADCS : begin
                adcs_tx=1'b1;
                next_state = IDLE;
            end
            
            default : begin
                next_state = IDLE;
            end
        endcase
    end
      
  
endmodule
