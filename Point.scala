// Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 4.2)
  println(s"创建的坐标点: $point")
  
  // 保存到随机命名的文件中
  import java.io.PrintWriter
  import java.io.File
  import scala.util.Random
  
  val randomFileName = s"PointData_${System.currentTimeMillis()}.txt"
  val file = new File(randomFileName)
  
  val writer = new PrintWriter(file)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $randomFileName")
}