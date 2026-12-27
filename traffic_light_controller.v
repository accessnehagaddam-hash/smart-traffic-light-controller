module traffic_light (
    input clk,
    input reset,
    output reg [2:0] road_a,
    output reg [2:0] road_b
);
    reg [1:0] state;
    reg [3:0] count;

    localparam A_GREEN = 0, A_YELLOW = 1,
               B_GREEN = 2, B_YELLOW = 3;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= A_GREEN;
            count <= 0;
        end else begin
            case (state)
                A_GREEN, B_GREEN: begin
                    if (count == 9) begin
                        state <= state + 1'b1;
                        count <= 0;
                    end else count <= count + 1'b1;
                end
                A_YELLOW, B_YELLOW: begin
                    if (count == 2) begin
                        state <= state + 1'b1;
                        count <= 0;
                    end else count <= count + 1'b1;
                end
                default: begin
                    state <= A_GREEN;
                    count <= 0;
                end
            endcase
        end
    end

    always @(*) begin
        case (state)
            A_GREEN:  {road_a, road_b} = {3'b001, 3'b100};
            A_YELLOW: {road_a, road_b} = {3'b010, 3'b100};
            B_GREEN:  {road_a, road_b} = {3'b100, 3'b001};
            B_YELLOW: {road_a, road_b} = {3'b100, 3'b010};
            default:  {road_a, road_b} = {3'b100, 3'b100};
        endcase
    end
endmodule
