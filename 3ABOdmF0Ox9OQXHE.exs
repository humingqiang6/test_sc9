# Exemplo de concorrência com processos em Elixir
# Este código demonstra como criar e gerenciar processos concorrentes

# Função simples para demonstrar um processo
defmodule ExemploProcesso do
  def hello(nome) do
    receive do
      {:msg, remetente, mensagem} ->
        send(remetente, {:resposta, "Olá #{nome}, recebi sua mensagem: #{mensagem}"})
    end
  end

  def contador(inicio, fim) do
    Enum.each(inicio..fim, fn i ->
      IO.puts("Contador #{self()} - Valor: #{i}")
      :timer.sleep(100) # Espera 100ms entre cada iteração
    end)
  end
end

# Função principal para demonstrar concorrência
defmodule DemonstracaoConcorrencia do
  def exemplo_simples do
    # Criação de um processo
    pid = spawn(ExemploProcesso, :hello, ["Elixir"])
    
    # Envia uma mensagem para o processo
    send(pid, {:msg, self(), "Olá do processo principal!"})
    
    # Recebe a resposta
    receive do
      {:resposta, resposta} ->
        IO.puts("Resposta recebida: #{resposta}")
    after
      5000 -> # Timeout de 5 segundos
        IO.puts("Nenhuma resposta recebida")
    end
  end

  def exemplo_multiplos_processos do
    # Criação de múltiplos processos concorrentes
    processos = for i <- 1..5 do
      spawn(fn -> ExemploProcesso.contador(i*10, i*10+2) end)
    end
    
    # Aguarda todos os processos terminarem
    Enum.each(processos, fn pid ->
      ref = Process.monitor(pid)
      receive do
        {:DOWN, ^ref, :process, ^pid, _reason} -> :ok
      end
    end)
  end

  def exemplo_linkado do
    # Processos linkados - se um falhar, o outro também é afetado
    spawn_link(fn ->
      :timer.sleep(1000)
      raise "Erro no processo linkado!"
    end)
    
    # Este processo irá falhar junto com o anterior
    receive do
      msg -> IO.inspect(msg)
    after
      2000 -> IO.puts("Processo principal sobreviveu (isso não deve acontecer se os processos estiverem linkados)")
    end
  rescue
    e -> IO.puts("Capturado erro: #{e.message}")
  end

  def exemplo_agent do
    # Usando Agent para manter estado entre processos
    {:ok, pid} = Agent.start_link(fn -> 0 end, name: :contador)
    
    # Incrementa o contador em paralelo
    1..10 |> Enum.each(fn _ ->
      spawn(fn -> 
        valor_atual = Agent.get(:contador, &(&1))
        :timer.sleep(:rand.uniform(10)) # Pequeno atraso aleatório
        Agent.update(:contador, &(&1 + 1))
      end)
    end)
    
    # Aguarda um tempo para que todas as operações sejam concluídas
    :timer.sleep(100)
    
    # Obtém o valor final
    valor_final = Agent.get(:contador, &(&1))
    IO.puts("Valor final do contador: #{valor_final}")
    
    # Encerra o agente
    Agent.stop(:contador)
  end
end

# Execução dos exemplos
IO.puts("=== Exemplo Simples ===")
DemonstracaoConcorrencia.exemplo_simples

IO.puts("\n=== Exemplo com Múltiplos Processos ===")
DemonstracaoConcorrencia.exemplo_multiplos_processos

IO.puts("\n=== Exemplo com Agent ===")
DemonstracaoConcorrencia.exemplo_agent

IO.puts("\n=== Fim da Demonstração ===")