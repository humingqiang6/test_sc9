// Тестовая плата для D-триггера
`timescale 1ns / 1ps

module d_flipflop_test;

    // Объявление сигналов
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;

    // Инстанс D-триггера (предполагается, что модуль d_flipflop уже существует)
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10 нс
    end

    // Тестовые векторы
    initial begin
        // Инициализация сигналов
        reset = 1;
        d = 0;
        
        // Сброс
        #10;
        reset = 0;
        
        // Тестирование различных значений D
        #10;
        d = 1;
        #10;
        d = 0;
        #10;
        d = 1;
        #10;
        d = 0;
        #10;
        d = 1;
        #10;
        
        // Завершение симуляции
        $finish;
    end

    // Отслеживание сигналов
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_bar: %b", 
                 $time, reset, d, q, q_bar);
    end

endmodule