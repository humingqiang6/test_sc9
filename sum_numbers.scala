object SumList {
  def sumNumbers(numbers: List[Int]): Int = {
    numbers.sum
  }

  def main(args: Array[String]): Unit = {
    val numbers = List(1, 2, 3, 4, 5)
    println(s"Сумма чисел ${numbers.mkString(", ")} = ${sumNumbers(numbers)}")
  }
}