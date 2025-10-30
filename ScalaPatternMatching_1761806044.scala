object ScalaPatternMatchingExample extends App {
  // Define a simple ADT for demonstration
  sealed trait Expression
  case class Number(value: Int) extends Expression
  case class Add(left: Expression, right: Expression) extends Expression
  case class Multiply(left: Expression, right: Expression) extends Expression

  // Function that uses pattern matching to evaluate expressions
  def evaluate(expr: Expression): Int = expr match {
    case Number(value) => value
    case Add(left, right) => evaluate(left) + evaluate(right)
    case Multiply(left, right) => evaluate(left) * evaluate(right)
    case _ => throw new IllegalArgumentException("Unknown expression type")
  }

  // Example usage
  val expr = Add(Multiply(Number(3), Number(4)), Number(5))
  println(s"Expression: $expr")
  println(s"Result: ${evaluate(expr)}")

  // Pattern matching with guards
  def describeNumber(x: Int): String = x match {
    case n if n < 0 => "negative"
    case 0 => "zero"
    case n if n % 2 == 0 => s"$n is even"
    case n => s"$n is odd"
  }

  println(describeNumber(-5))
  println(describeNumber(0))
  println(describeNumber(4))
  println(describeNumber(7))
}