<?php

class ClasseMagica
{
    private $propriedades = [];

    // Método mágico chamado quando tentamos acessar uma propriedade inacessível
    public function __get($nome)
    {
        if (array_key_exists($nome, $this->propriedades)) {
            return $this->propriedades[$nome];
        }
        return null;
    }

    // Método mágico chamado quando tentamos definir um valor para uma propriedade inacessível
    public function __set($nome, $valor)
    {
        $this->propriedades[$nome] = $valor;
    }

    // Método mágico chamado quando tentamos chamar um método inacessível
    public function __call($nome, $argumentos)
    {
        echo "Tentando chamar o método: $nome\n";
        if (count($argumentos) > 0) {
            echo "Com argumentos: " . implode(", ", $argumentos) . "\n";
        }
        return "Método mágico __call executado";
    }

    // Método mágico chamado quando o objeto é convertido para string
    public function __toString()
    {
        return "Este é um objeto da classe ClasseMagica com " . count($this->propriedades) . " propriedades.";
    }

    // Método mágico chamado quando o objeto é clonado
    public function __clone()
    {
        $this->propriedades = array_merge([], $this->propriedades);
    }

    // Método mágico chamado quando o objeto é serializado
    public function __sleep()
    {
        return ['propriedades'];
    }

    // Método mágico chamado quando o objeto é desserializado
    public function __wakeup()
    {
        if (!is_array($this->propriedades)) {
            $this->propriedades = [];
        }
    }

    // Método mágico chamado quando verificamos se uma propriedade existe
    public function __isset($nome)
    {
        return isset($this->propriedades[$nome]);
    }

    // Método mágico chamado quando uma propriedade é unset
    public function __unset($nome)
    {
        unset($this->propriedades[$nome]);
    }
}

// Exemplo de uso
$objeto = new ClasseMagica();

// Usando __set
$objeto->nome = "Exemplo";
$objeto->idade = 30;

// Usando __get
echo $objeto->nome . "\n"; // Exibe: Exemplo
echo $objeto->idade . "\n"; // Exibe: 30

// Usando __isset
var_dump(isset($objeto->nome)); // true
var_dump(isset($objeto->inexistente)); // false

// Usando __toString
echo $objeto . "\n";

// Usando __call
$objeto->metodoInexistente("arg1", "arg2");

// Usando __unset
unset($objeto->idade);
var_dump(isset($objeto->idade)); // false