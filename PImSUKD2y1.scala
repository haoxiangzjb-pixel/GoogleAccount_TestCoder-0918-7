object SumFunction {
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  def sumListRecursive(numbers: List[Int]): Int = {
    numbers match {
      case Nil => 0
      case head :: tail => head + sumListRecursive(tail)
    }
  }

  def main(args: Array[String]): Unit = {
    val numbers = List(1, 2, 3, 4, 5)
    println(s"Sum of $numbers is: ${sumList(numbers)}")
    println(s"Sum using recursion: ${sumListRecursive(numbers)}")
  }
}