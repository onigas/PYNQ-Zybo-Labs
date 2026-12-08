`timescale 1ns / 1ps

module simple_i2s_tx (
    input  wire        aclk,          // 100 MHz AXI órajel
    input  wire        aresetn,       // Aktív-alacsony reset
    input  wire        mclk,          // ~12.288 MHz Audio Master Clock

    // AXI4-Stream Slave interfész (32-bit: [31:16] Right, [15:0] Left)
    input  wire [31:0] s_axis_tdata,
    input  wire        s_axis_tvalid,
    output wire        s_axis_tready,
    input  wire        s_axis_tlast,

    // I2S kimenetek az SSM2603 felé
    output reg         bclk,          // Bit Clock (MCLK / 4)
    output reg         lrclk,         // Word Select / LRCLK (MCLK / 256 = 48 kHz)
    output reg         sdata          // Serial Data
);

    reg [7:0]  bit_cnt = 8'd0;
    reg [31:0] shift_sample = 32'd0;

    // 2-fokozatú handshake az aclk és mclk között (1-bites toggle)
    reg        wr_toggle_aclk = 1'b0;
    reg [31:0] holding_reg    = 32'd0;

    reg [2:0]  wr_sync_mclk   = 3'b000;
    reg        rd_toggle_mclk = 1'b0;
    reg [2:0]  rd_sync_aclk   = 3'b000;

    // Akkor fogadunk új szót AXI-ról, ha a holding_reg üres (wr_toggle == rd_toggle)
    assign s_axis_tready = (wr_toggle_aclk == rd_sync_aclk[2]);

    always @(posedge aclk) begin
        if (!aresetn) begin
            wr_toggle_aclk <= 1'b0;
            holding_reg    <= 32'd0;
            rd_sync_aclk   <= 3'b000;
        end else begin
            rd_sync_aclk <= {rd_sync_aclk[1:0], rd_toggle_mclk};

            if (s_axis_tvalid && s_axis_tready) begin
                holding_reg    <= s_axis_tdata;
                wr_toggle_aclk <= ~wr_toggle_aclk;
            end
        end
    end

    always @(posedge mclk) begin
        wr_sync_mclk <= {wr_sync_mclk[1:0], wr_toggle_aclk};

        bit_cnt <= bit_cnt + 8'd1;
        bclk    <= bit_cnt[1];

        // Minden 256. MCLK ciklusban (LRCLK lefutó éle elõtt 1 BCLK-val) új minta betöltése
        if (bit_cnt == 8'd0) begin
            if (wr_sync_mclk[2] != rd_toggle_mclk) begin
                shift_sample   <= holding_reg;
                rd_toggle_mclk <= ~rd_toggle_mclk;
            end else begin
                // Ha épp nincs új adat (pl. DMA szünet), csendet küldünk, nem ismétlünk!
                shift_sample <= 32'd0;
            end
        end

        if (bit_cnt[1:0] == 2'b00) begin
            lrclk <= bit_cnt[7];

            if (bit_cnt[7] == 1'b0) begin
                if (bit_cnt[6:2] >= 5'd1 && bit_cnt[6:2] <= 5'd16)
                    sdata <= shift_sample[16 - bit_cnt[6:2]];
                else
                    sdata <= 1'b0;
            end else begin
                if (bit_cnt[6:2] >= 5'd1 && bit_cnt[6:2] <= 5'd16)
                    sdata <= shift_sample[32 - bit_cnt[6:2]];
                else
                    sdata <= 1'b0;
            end
        end
    end

endmodule
