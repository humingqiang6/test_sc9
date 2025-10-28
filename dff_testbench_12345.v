// Тестовая плата для D-триггера
module dff_testbench();
  
  // Объявление сигналов
  reg clk;
  reg rst_n;  // Асинхронный сброс (активный низкий уровень)
  reg d;
  wire q, q_bar;
  
  // Создание экземпляра тестируемого модуля (D-триггер)
  // Предполагаем, что модуль D-триггера называется d_flip_flop
  d_flip_flop uut (
    .clk(clk),
    .rst_n(rst_n),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Генерация тактового сигнала (период 10 единиц времени)
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Инвертируем clk каждые 5 единиц времени
  end
  
  // Тестирование
  initial begin
    // Открытие файла для записи результатов
    $dumpfile("dff_testbench.vcd");
    $dumpvars(0, dff_testbench);
    
    // Инициализация сигналов
    rst_n = 0;
    d = 0;
    
    // Сброс
    #15;
    rst_n = 1;  // Выход из сброса
    
    // Тестовые векторы
    #10 d = 1;      // Установка D в 1
    #10 d = 0;      // Установка D в 0
    #10 d = 1;      // Установка D в 1
    #10 d = 0;      // Установка D в 0
    #10 d = 1;      // Установка D в 1
    
    // Завершение моделирования
    #20 $finish;
  end
  
  // Мониторинг сигналов
  initial begin
    $monitor("Time: %0t | CLK: %b | RST_N: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, rst_n, d, q, q_bar);
  end

endmodule

// Пример реализации D-триггера для тестирования
module d_flip_flop(
  input clk,
  input rst_n,
  input d,
  output reg q,
  output wire q_bar
);

  assign q_bar = ~q;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
      q <= 0;  // Сброс в 0 при активном сигнале сброса
    else
      q <= d;  // Запоминание значения D на фронте тактового сигнала
  end

endmodule