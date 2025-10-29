import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class PointExample {
    public static void main(String[] args) {
        // 创建一个示例点
        Point point = new Point(3.5, 4.2);
        System.out.println("创建的点: " + point);
        
        // 将点的信息保存到随机命名的文件中
        String fileName = "point_data_" + new Random().nextInt(10000) + ".txt";
        
        try (FileWriter writer = new FileWriter(fileName)) {
            writer.write(point.toString());
            System.out.println("坐标点已保存到文件: " + fileName);
        } catch (IOException e) {
            System.err.println("写入文件时出错: " + e.getMessage());
        }
    }
}