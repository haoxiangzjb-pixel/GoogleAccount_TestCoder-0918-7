// Тестовая плата для D-триггера
`timescale 1ns / 1ps

module dff_testbench;
    reg clk;
    reg reset;
    reg d;
    wire q, q_bar;

    // Подключение тестируемого модуля (предполагаем, что он называется d_flip_flop)
    // d_flip_flop uut (
    //     .clk(clk),
    //     .reset(reset),
    //     .d(d),
    //     .q(q),
    //     .q_bar(q_bar)
    // );

    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Тактовый период 10
    end

    // Тестирование
    initial begin
        // Инициализация сигналов
        reset = 1;
        d = 0;
        #10;
        reset = 0;
        #10;

        // Тестовые векторы
        d = 1; #20;
        d = 0; #20;
        d = 1; #20;
        d = 0; #20;

        $finish;
    end

    // Отслеживание сигналов
    initial begin
        $monitor("Time: %0t, CLK: %b, RESET: %b, D: %b, Q: %b, Q_BAR: %b", $time, clk, reset, d, q, q_bar);
    end
endmodule