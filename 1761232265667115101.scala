object RandomSumFunction {
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  def main(args: Array[String]): Unit = {
    val testList = List(10, 20, 30)
    println(s"Sum of $testList is: ${sumList(testList)}")
  }
}
