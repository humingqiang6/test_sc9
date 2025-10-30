object PatternMatchingExample extends App {
  def matchExample(x: Any): String = x match {
    case 1 => "Uno"
    case "dos" => "Dos como string"
    case n: Int if n > 10 => s"Un número entero mayor que 10: $n"
    case n: Int => s"Un número entero: $n"
    case s: String => s"Una cadena de texto: $s"
    case _ => "Cualquier otra cosa"
  }

  // Ejemplos de uso
  println(matchExample(1))           // "Uno"
  println(matchExample("dos"))       // "Dos como string"
  println(matchExample(15))          // "Un número entero mayor que 10: 15"
  println(matchExample(5))           // "Un número entero: 5"
  println(matchExample("hola"))      // "Una cadena de texto: hola"
  println(matchExample(List(1,2,3))) // "Cualquier otra cosa"
}