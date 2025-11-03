# Arquivo com macro Crystal para gerar métodos com nomes aleatórios
# Gerado com nome aleatório: macro_u1firdnx.cr

# Macro que gera métodos dinamicamente
macro define_random_methods(*method_names)
  {% for method_name in method_names %}
    # Método gerado dinamicamente: {{method_name}}
    def {{method_name.id}}
      puts "Executando o método {{method_name.id}}!"
      return "Resultado do método {{method_name.id}}"
    end
    
    # Método para verificar se {{method_name.id}} está implementado
    def {{method_name.id}}?
      true
    end
  {% end %}
end

# Usando o macro para definir métodos com nomes aleatórios
class RandomMethodGenerator
  define_random_methods(jump, run, sing, dance, think, create, explore, discover)
  
  def initialize
    @methods_count = 8
  end
  
  def list_methods
    %w[jump run sing dance think create explore discover].each do |method_name|
      puts "- #{method_name}"
    end
  end
end

# Exemplo de uso
generator = RandomMethodGenerator.new
puts "Métodos disponíveis:"
generator.list_methods
puts

# Chamando alguns métodos gerados pelo macro
puts generator.jump
puts generator.dance
puts generator.think
puts generator.explore

puts "\nVerificando se métodos existem:"
puts "Tem método 'sing?': #{generator.sing?}"
puts "Tem método 'run?': #{generator.run?}"