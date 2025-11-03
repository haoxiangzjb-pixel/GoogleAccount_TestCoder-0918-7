# Exemplo de concorrência com processos em Elixir

defmodule ConcorrenciaElixir do
  def exemplo_spawn do
    IO.puts "\n=== Exemplo 1: Usando spawn ==="
    
    # Criando um processo que envia uma mensagem
    pid = spawn(fn ->
      # Simula algum trabalho
      Process.sleep(100)
      send(self(), {:resultado, "Processo finalizado"})
    end)
    
    # Aguarda a mensagem com timeout
    receive do
      {:resultado, msg} ->
        IO.puts("Recebido: #{msg}")
    after
      1000 ->
        IO.puts("Timeout: Nenhuma mensagem recebida")
    end
    
    pid
  end

  def exemplo_multiplos_processos do
    IO.puts "\n=== Exemplo 2: Múltiplos processos concorrentes ==="
    
    # Lista de números para calcular o quadrado
    numeros = [1, 2, 3, 4, 5]
    
    # Inicia múltiplos processos para calcular quadrados concorrentemente
    pids = 
      for n <- numeros do
        spawn(fn ->
          Process.sleep(50)  # Pequeno atraso para simular trabalho
          resultado = n * n
          send(self(), {:quadrado, n, resultado})
        end)
      end
    
    # Aguarda os resultados de todos os processos
    for _ <- pids do
      receive do
        {:quadrado, entrada, saida} -> 
          IO.puts("Quadrado de #{entrada} é #{saida}")
      after
        1000 ->
          IO.puts("Timeout ao esperar resultado")
      end
    end
  end

  def exemplo_task do
    IO.puts "\n=== Exemplo 3: Usando Tasks ==="
    
    # Cria tarefas concorrentes
    tasks = 
      for n <- [6, 7, 8, 9, 10] do
        Task.async(fn -> n * n end)
      end
    
    # Aguarda os resultados
    resultados = Task.await_many(tasks, 5000)
    
    # Exibe os resultados
    Enum.zip([6, 7, 8, 9, 10], resultados)
    |> Enum.each(fn {entrada, saida} -> 
      IO.puts("Quadrado de #{entrada} é #{saida}")
    end)
  end

  def exemplo_servidor_estado do
    IO.puts "\n=== Exemplo 4: Servidor com estado ==="
    
    # Inicia um servidor de contador
    pid = spawn(fn -> contador_loop(0) end)
    
    # Incrementa o contador
    send(pid, {:incrementar, self()})
    
    # Recebe o resultado
    receive do
      {:resposta, valor} -> 
        IO.puts("Contador após primeiro incremento: #{valor}")
    after
      1000 ->
        IO.puts("Timeout ao esperar resposta do contador")
    end
    
    # Mais incrementos
    send(pid, {:incrementar, self()})
    send(pid, {:incrementar, self()})
    
    receive do
      {:resposta, valor} -> 
        IO.puts("Contador após mais incrementos: #{valor}")
    after
      1000 ->
        IO.puts("Timeout ao esperar resposta do contador")
    end
    
    # Obter valor atual
    send(pid, {:obter_valor, self()})
    
    receive do
      {:resposta, valor} -> 
        IO.puts("Valor final do contador: #{valor}")
    after
      1000 ->
        IO.puts("Timeout ao esperar resposta do contador")
    end
  end

  defp contador_loop(contador) do
    receive do
      {:incrementar, sender} ->
        novo_contador = contador + 1
        send(sender, {:resposta, novo_contador})
        contador_loop(novo_contador)
      {:obter_valor, sender} ->
        send(sender, {:resposta, contador})
        contador_loop(contador)
    end
  end

  def executar_todos_exemplos do
    IO.puts "Exemplo de concorrência com processos em Elixir"
    exemplo_spawn()
    exemplo_multiplos_processos()
    exemplo_task()
    exemplo_servidor_estado()
    IO.puts "\nExemplo de concorrência em Elixir concluído!"
  end
end

# Executa todos os exemplos
ConcorrenciaElixir.executar_todos_exemplos()