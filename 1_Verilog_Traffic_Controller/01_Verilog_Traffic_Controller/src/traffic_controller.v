
module traffic_controller #(
    parameter TICKS_PER_STATE = 5
)(
    input wire clk,
    input wire reset,
    output reg red,
    output reg yellow,
    output reg green
);

    localparam RED_STATE    = 2'b00;
    localparam GREEN_STATE  = 2'b01;
    localparam YELLOW_STATE = 2'b10;

    reg [1:0] state;
    reg [31:0] counter;

    always @(posedge clk) begin
        if (reset) begin
            state <= RED_STATE;
            counter <= 0;
        end
        else begin
            if (counter == TICKS_PER_STATE - 1) begin
                counter <= 0;

                case (state)
                    RED_STATE:    state <= GREEN_STATE;
                    GREEN_STATE:  state <= YELLOW_STATE;
                    YELLOW_STATE: state <= RED_STATE;
                    default:      state <= RED_STATE;
                endcase
            end
            else begin
                counter <= counter + 1;
            end
        end
    end

    always @(*) begin
        red = 0;
        yellow = 0;
        green = 0;

        case (state)
            RED_STATE:    red = 1;
            GREEN_STATE:  green = 1;
            YELLOW_STATE: yellow = 1;
            default:      red = 1;
        endcase
    end

endmodule
