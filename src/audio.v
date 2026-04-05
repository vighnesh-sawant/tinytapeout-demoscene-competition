`default_nettype none

module audio(
    input  wire clk,
    input  wire rst_n,
    output reg  audio_out
);

    reg [25:0] beat_counter;
    wire [2:0] note_index = beat_counter[25:23];

    reg [15:0] tone_counter;
    reg [15:0] tone_limit;

    always @(posedge clk) begin
        if (!rst_n) begin
            beat_counter <= 0;
            tone_counter <= 0;
            audio_out    <= 0;
        end else begin
            beat_counter <= beat_counter + 1;

            if (tone_counter == 0) begin
                tone_counter <= tone_limit;
                audio_out <= ~audio_out;
            end else begin
                tone_counter <= tone_counter - 1;
            end
            if (beat_counter[22:20] == 3'b111) begin
                audio_out <= 0;
            end else if (tone_counter < (tone_limit >> 4)) begin
                audio_out <= 1;
            end else begin
                audio_out <= 0;
            end
        end
    end

    always_comb begin
        case (note_index)
            3'd0: tone_limit = 16'd47777;
            3'd1: tone_limit = 16'd37921;
            3'd2: tone_limit = 16'd31888;
            3'd3: tone_limit = 16'd25310;

            3'd4: tone_limit = 16'd35793;
            3'd5: tone_limit = 16'd28409;
            3'd6: tone_limit = 16'd23889;
            3'd7: tone_limit = 16'd18961;
            default: tone_limit = 16'd47777;
        endcase
    end

endmodule
