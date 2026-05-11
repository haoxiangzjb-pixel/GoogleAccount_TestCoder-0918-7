// 交通灯控制器状态机
// 状态：NS_GREEN (南北绿，东西红) -> NS_YELLOW (南北黄，东西红) 
//      -> EW_GREEN (东西绿，南北红) -> EW_YELLOW (东西黄，南北红) -> 回到 NS_GREEN

module traffic_light_controller (
    input wire clk,           // 时钟信号
    input wire rst_n,         // 异步复位，低电平有效
    output reg [2:0] ns_light, // 南北方向灯：[2]=绿，[1]=黄，[0]=红
    output reg [2:0] ew_light  // 东西方向灯：[2]=绿，[1]=黄，[0]=红
);

    // 状态定义
    localparam NS_GREEN  = 2'b00;   // 南北绿灯
    localparam NS_YELLOW = 2'b01;   // 南北黄灯
    localparam EW_GREEN  = 2'b10;   // 东西绿灯
    localparam EW_YELLOW = 2'b11;   // 东西黄灯

    reg [1:0] current_state;
    reg [1:0] next_state;
    
    // 计数器用于控制每个状态的持续时间
    reg [31:0] counter;
    localparam GREEN_TIME  = 30000000;  // 绿灯持续时间（假设50MHz时钟，约30秒）
    localparam YELLOW_TIME = 5000000;   // 黄灯持续时间（约5秒）

    // 状态寄存器更新
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= NS_GREEN;
        else
            current_state <= next_state;
    end

    // 下一状态逻辑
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

    // 计数器逻辑
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            counter <= 0;
        else if (current_state != next_state)
            counter <= 0;  // 状态切换时重置计数器
        else
            counter <= counter + 1;
    end

    // 输出逻辑（Moore型状态机）
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            ns_light <= 3'b001;  // 南北红灯
            ew_light <= 3'b100;  // 东西绿灯（实际应为红，初始状态设为安全状态）
        end else begin
            case (current_state)
                NS_GREEN: begin
                    ns_light <= 3'b100;  // 南北绿
                    ew_light <= 3'b001;  // 东西红
                end
                NS_YELLOW: begin
                    ns_light <= 3'b010;  // 南北黄
                    ew_light <= 3'b001;  // 东西红
                end
                EW_GREEN: begin
                    ns_light <= 3'b001;  // 南北红
                    ew_light <= 3'b100;  // 东西绿
                end
                EW_YELLOW: begin
                    ns_light <= 3'b001;  // 南北红
                    ew_light <= 3'b010;  // 东西黄
                end
                default: begin
                    ns_light <= 3'b001;
                    ew_light <= 3'b001;
                end
            endcase
        end
    end

endmodule
