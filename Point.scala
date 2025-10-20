// 定义一个表示坐标点的Scala样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 示例用法
object PointApp extends App {
  val point1 = Point(3.0, 4.0)
  val point2 = Point(-1.5, 2.7)
  
  println(s"创建的点: $point1")
  println(s"另一个点: $point2")
  
  // 计算两点之间的距离
  def distance(p1: Point, p2: Point): Double = {
    math.sqrt(math.pow(p2.x - p1.x, 2) + math.pow(p2.y - p1.y, 2))
  }
  
  println(s"两点之间的距离: ${distance(point1, point2)}")
}