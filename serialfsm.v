module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output [7:0] out_byte,
    output done
); //

    
    parameter Idle=1, Append=2, AppendOver=3, Done = 4, Error=5;
    reg[2:0] state, nextState;
    reg[3:0] bitCounter;
    reg[7:0] in_byte;
    
    always @(posedge clk) begin
        if(reset)
            state <= Idle;
        else
            state <= nextState;
    end
    
    always @(posedge clk) begin
        if(reset)
			bitCounter <= 0;
        else if(state != Append)
            bitCounter <= 0;
        else begin
            bitCounter <= bitCounter + 1;
            in_byte <= {in, in_byte[7:1]};
        end
    end

          
            
            
    always @(*) begin
        case(state)
            Idle: begin
                if(in) begin
                    nextState = Idle;
                end
                else
                    nextState = Append;
            end
            
            Append: begin
                if(bitCounter==7)
                    nextState = AppendOver;
                else
                    nextState = Append;
                
            end
            
            AppendOver: begin
                if(in) 
                    nextState = Done;
                else begin
                    nextState = Error;
                end
            end
            	
            Done: begin
                if(in)
               	   nextState = Idle;
                else
                   nextState = Append;
                
            end
            Error: begin
                if(in) 
                    nextState = Idle;
                else
                    nextState = Error;
            end
            
                
        endcase
    end

    assign done = (state == Done);
    assign out_byte = in_byte;               
    
    
endmodule
