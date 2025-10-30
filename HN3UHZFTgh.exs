# Exemplo de concorrência com processos em Elixir
# Demonstração de criação e comunicação entre processos

defmodule ConcorrenciaElixir do
  # Função que será executada em um processo separado
  def worker(nome) do
    receive do
      {:msg, conteudo, remetente} ->
        IO.puts("Processo #{nome} recebeu: #{conteudo}")
        send remetente, {:resposta, "Processado por #{nome}"}
    end
  end

  # Função para demonstrar spawn de processos
  def exemplo_spawn do
    IO.puts("=== Exemplo com spawn ===")
    
    # Cria um novo processo
    pid = spawn(fn -> worker("Worker-1") end)
    
    # Envia uma mensagem para o processo
    send pid, {:msg, "Olá do processo principal!", self()}
    
    # Recebe a resposta
    receive do
      {:resposta, resposta} ->
        IO.puts("Resposta recebida: #{resposta}")
    after
      5000 ->
        IO.puts("Tempo esgotado esperando resposta")
    end
  end

  # Função para demonstrar múltiplos processos concorrentes
  def exemplo_multiplos_processos do
    IO.puts("\n=== Exemplo com múltiplos processos ===")
    
    # Cria uma lista de tarefas para processar concorrentemente
    tarefas = ["Tarefa-A", "Tarefa-B", "Tarefa-C", "Tarefa-D"]
    
    # Função que simula processamento em uma tarefa
    processar_tarefa = fn tarefa ->
      # Simula tempo de processamento
      :timer.sleep(:rand.uniform(1000))
      "Processamento concluído para #{tarefa}"
    end
    
    # Cria processos para cada tarefa
    pids = Enum.map(tarefas, fn tarefa ->
      spawn(fn ->
        resultado = processar_tarefa.(tarefa)
        send self(), {:resultado, tarefa, resultado}
      end)
    end)
    
    # Coleta os resultados
    Enum.each(1..length(tarefas), fn _ ->
      receive do
        {:resultado, tarefa, resultado} ->
          IO.puts(resultado)
      after
        2000 ->
          IO.puts("Tempo esgotado esperando resultado de #{tarefa}")
      end
    end)
  end

  # Função para demonstrar processos com estado
  def contador(nome, valor \\ 0) do
    receive do
      {:incrementar, remetente} ->
        novo_valor = valor + 1
        IO.puts("Contador #{nome}: #{novo_valor}")
        send remetente, {:valor, novo_valor}
        contador(nome, novo_valor)
      {:consultar, remetente} ->
        send remetente, {:valor, valor}
        contador(nome, valor)
      :parar ->
        IO.puts("Contador #{nome} parando...")
    end
  end

  def exemplo_contador do
    IO.puts("\n=== Exemplo com contador (processo com estado) ===")
    
    # Cria um processo contador
    pid = spawn(fn -> contador("Principal") end)
    
    # Envia comandos para incrementar
    send pid, {:incrementar, self()}
    send pid, {:incrementar, self()}
    send pid, {:incrementar, self()}
    
    # Consulta o valor atual
    send pid, {:consultar, self()}
    
    # Recebe as respostas
    Enum.each(1..4, fn _ ->
      receive do
        {:valor, valor} ->
          IO.puts("Valor recebido: #{valor}")
      after
        1000 ->
          IO.puts("Tempo esgotado esperando valor")
      end
    end)
  end

  # Função principal para executar todos os exemplos
  def executar_todos_os_exemplos do
    exemplo_spawn()
    exemplo_multiplos_processos()
    exemplo_contador()
  end
end

# Executa os exemplos
ConcorrenciaElixir.executar_todos_os_exemplos()

# Demonstração adicional com Task (abstração de processos)
IO.puts("\n=== Exemplo com Task (abstração de processos) ===")

# Cria tarefas concorrentes
tarefas = [
  Task.async(fn -> :timer.sleep(1000) && "Tarefa 1 concluída" end),
  Task.async(fn -> :timer.sleep(500) && "Tarefa 2 concluída" end),
  Task.async(fn -> :timer.sleep(1500) && "Tarefa 3 concluída" end)
]

# Coleta os resultados
resultados = Enum.map(tarefas, &Task.await/1)
Enum.each(resultados, &IO.puts/1)