// D-триггер
module d_flip_flop (
    input clk,
    input rst,
    input d,
    output reg q
);

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else
            q <= d;
    end

endmodule

// Тестовая плата для D-триггера
module tb_d_flip_flop;

    reg clk;
    reg rst;
    reg d;
    wire q;

    // Инициализация D-триггера
    d_flip_flop uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q)
    );

    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Тактовый сигнал с периодом 10
    end

    // Тестирование
    initial begin
        // Инициализация
        rst = 1;
        d = 0;
        #10;

        // Сброс
        rst = 0;
        #10;

        // Подача данных
        d = 1;
        #20;

        d = 0;
        #20;

        d = 1;
        #20;

        // Завершение
        #20;
        $finish;
    end

    // Отображение результатов
    initial begin
        $monitor("Time: %0t, Clk: %b, Rst: %b, D: %b, Q: %b", $time, clk, rst, d, q);
    end

endmodule