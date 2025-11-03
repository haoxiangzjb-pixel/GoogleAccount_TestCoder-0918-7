object PatternMatchingExample {
  def matchExample(input: Any): String = input match {
    case x: Int if x < 0 => "Negative integer"
    case 0 => "Zero"
    case x: Int if x > 0 => "Positive integer"
    case s: String if s.isEmpty => "Empty string"
    case s: String => s"String with length ${s.length}"
    case _: List[_] => "A list"
    case Some(value) => s"Option with value: $value"
    case None => "Option with no value"
    case _ => "Unknown type"
  }

  def main(args: Array[String]): Unit = {
    println(matchExample(-5))        // Negative integer
    println(matchExample(0))         // Zero
    println(matchExample(10))        // Positive integer
    println(matchExample(""))        // Empty string
    println(matchExample("Hello"))   // String with length 5
    println(matchExample(List(1, 2, 3))) // A list
    println(matchExample(Some(42)))  // Option with value: 42
    println(matchExample(None))      // Option with no value
    println(matchExample(3.14))      // Unknown type
  }
}