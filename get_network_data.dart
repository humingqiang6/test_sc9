import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> getNetworkDataAndSave(String url) async {
  try {
    // 使用http包获取网络数据
    http.Response response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 获取响应数据
      String responseBody = response.body;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 创建文件并写入数据
      File file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('数据已保存到文件: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时出错: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成8位随机字符串
  for (int i = 0; i < 8; i++) {
    int randomChar = random.nextInt(36); // 0-9, a-z
    if (randomChar < 10) {
      randomString += (randomChar + 48).toString(); // 0-9
    } else {
      randomString += String.fromCharCode(randomChar - 10 + 97); // a-z
    }
  }
  
  return '/workspace/${randomString}.dart';
}

/// 使用示例
void main() async {
  // 示例：获取一个JSON API的数据
  try {
    String fileName = await getNetworkDataAndSave('https://jsonplaceholder.typicode.com/posts/1');
    print('成功保存数据到: $fileName');
  } catch (e) {
    print('操作失败: $e');
  }
}