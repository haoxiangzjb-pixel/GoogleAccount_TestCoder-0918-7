// Bancada de testes para um flip-flop D
module testbench_d_flipflop;
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;

  // Instanciando o flip-flop D
  d_flipflop dut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );

  // Gerando o clock
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // Clock com período de 10 unidades de tempo
  end

  // Testes
  initial begin
    // Inicializando sinais
    reset = 1;
    d = 0;
    #10;
    
    // Saindo do reset
    reset = 0;
    #10;
    
    // Testando diferentes valores de entrada
    d = 1;
    #20;
    
    d = 0;
    #20;
    
    d = 1;
    #20;
    
    d = 0;
    #20;
    
    // Finalizando simulação
    #20;
    $display("Simulação concluída");
    $finish;
  end

  // Monitorando os sinais
  initial begin
    $monitor("Tempo: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end
endmodule

// Definição do flip-flop D para teste
module d_flipflop(input clk, reset, d, output reg q, output reg q_bar);

  always @(posedge clk or posedge reset) begin
    if (reset) begin
      q <= 0;
      q_bar <= 1;
    end else begin
      q <= d;
      q_bar <= ~d;
    end
  end

endmodule