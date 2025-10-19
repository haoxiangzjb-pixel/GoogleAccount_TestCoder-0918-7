// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 7.2)
  
  // 将坐标点信息保存到随机命名的文件中
  import java.io.PrintWriter
  import java.util.UUID
  
  val fileName = s"point_${UUID.randomUUID().toString}.txt"
  val writer = new PrintWriter(fileName)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $fileName")
  println(s"坐标点信息: $point")
}