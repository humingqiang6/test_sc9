/**
 * Um exemplo de trait Scala com métodos abstratos e concretos
 */
trait ExemploTrait {
  // Método abstrato - deve ser implementado pelas classes que estenderem este trait
  def metodoAbstrato(): String

  // Método concreto - já tem implementação
  def metodoConcreto(): String = {
    "Este é um método concreto do trait"
  }

  // Outro método abstrato
  def calcular(valor: Int): Int

  // Outro método concreto
  def mensagemPadrao(): String = {
    "Mensagem padrão do trait"
  }
}

// Exemplo de classe que implementa o trait
class ExemploClasse extends ExemploTrait {
  def metodoAbstrato(): String = {
    "Implementação do método abstrato na classe"
  }

  def calcular(valor: Int): Int = {
    valor * 2
  }
}