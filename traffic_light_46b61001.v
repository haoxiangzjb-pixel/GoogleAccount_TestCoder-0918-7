module traffic_light_controller (
    input wire clk,
    input wire rst_n,
    input wire [31:0] timer_val,  // 计时器输入，单位：时钟周期
    output reg [2:0] ns_light,    // 南北灯：2=绿, 1=黄, 0=红
    output reg [2:0] ew_light     // 东西灯：2=绿, 1=黄, 0=红
);

    // 状态定义
    localparam NS_GREEN  = 2'b00;  // 南北绿，东西红
    localparam NS_YELLOW = 2'b01;  // 南北黄，东西红
    localparam EW_GREEN  = 2'b10;  // 东西绿，南北红
    localparam EW_YELLOW = 2'b11;  // 东西黄，南北红

    reg [1:0] current_state, next_state;
    reg [31:0] counter;
    
    // 时间配置（可根据需要调整）
    localparam GREEN_TIME  = 30;  // 绿灯持续时间
    localparam YELLOW_TIME = 5;   // 黄灯持续时间

    // 时序逻辑：状态寄存器更新
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= NS_GREEN;
        else
            current_state <= next_state;
    end

    // 时序逻辑：计数器
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            counter <= 0;
        else if (counter >= (next_state == NS_YELLOW || next_state == EW_YELLOW ? YELLOW_TIME : GREEN_TIME))
            counter <= 0;
        else
            counter <= counter + 1;
    end

    // 组合逻辑：下一状态判断
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                if (counter >= GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            NS_YELLOW: begin
                if (counter >= YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            end
            EW_GREEN: begin
                if (counter >= GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            EW_YELLOW: begin
                if (counter >= YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            end
            default: next_state = NS_GREEN;
        endcase
    end

    // 组合逻辑：输出控制 (Moore型状态机)
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b100;  // 绿
                ew_light = 3'b001;  // 红
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // 黄
                ew_light = 3'b001;  // 红
            end
            EW_GREEN: begin
                ns_light = 3'b001;  // 红
                ew_light = 3'b100;  // 绿
            end
            EW_YELLOW: begin
                ns_light = 3'b001;  // 红
                ew_light = 3'b010;  // 黄
            end
            default: begin
                ns_light = 3'b001;
                ew_light = 3'b001;
            end
        endcase
    end

endmodule
