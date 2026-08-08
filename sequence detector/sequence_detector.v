module sequence_detector(
    input clk,
    input reset,
    input din,
    output reg detected
);

reg [1:0] state;

parameter S0 = 2'b00;
parameter S1 = 2'b01;
parameter S2 = 2'b10;
parameter S3 = 2'b11;


always @(posedge clk or posedge reset)
begin
    if(reset)
        state <= S0;
    else
    begin
        case(state)

        S0:
            if(din)
                state <= S1;
            else
                state <= S0;

        S1:
            if(din)
                state <= S1;
            else
                state <= S2;

        S2:
            if(din)
                state <= S3;
            else
                state <= S0;

        S3:
            if(din)
                state <= S1;
            else
                state <= S2;

        default:
            state <= S0;

        endcase
    end
end


always @(posedge clk or posedge reset)
begin
    if(reset)
        detected <= 0;
    else
    begin
        if(state == S3 && din == 1)
            detected <= 1;
        else
            detected <= 0;
    end
end

endmodule
