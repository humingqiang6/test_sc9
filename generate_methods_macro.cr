# Macro para gerar métodos em Crystal com nome aleatório
macro generate_methods(names)
  {% for name in names %}
    def {{name.id}}
      puts "Método {{name}} chamado!"
    end
  {% end %} 
end

# Exemplo de uso do macro
class ExampleClass
  generate_methods([foo, bar, baz, hello, world])
end

# Testando os métodos gerados
example = ExampleClass.new
example.foo
example.bar
example.baz
example.hello
example.world