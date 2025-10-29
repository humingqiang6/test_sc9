// 定义一个表示坐标点的Scala样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一个示例点
  val point = Point(3.5, 4.2)
  println(s"创建的点: $point")
  
  // 将点的信息保存到随机命名的文件中
  import java.io.PrintWriter
  import java.io.File
  import scala.util.Random
  
  val fileName = s"point_data_${Random.nextInt(10000)}.txt"
  val file = new File(fileName)
  
  val writer = new PrintWriter(file)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $fileName")
}