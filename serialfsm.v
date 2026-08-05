module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output done
); 
    
    parameter Idle=1, Append=2, AppendOver=3, Done = 4, Error=5;
    reg[2:0] state, nextState;
    reg[3:0] bitCounter;
    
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
        else
            bitCounter <= bitCounter + 1;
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
                else
                    nextState = Error;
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
                    
    
    
endmodule
