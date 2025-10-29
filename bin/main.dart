import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    print('Fetching data from: $url');
    
    // 发起网络请求
    final response = await http.get(
      Uri.parse(url),
      headers: {'User-Agent': 'Dart Network Data Fetcher 1.0'}
    );
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 确定保存目录
      String saveDirectory = directory ?? Directory.current.path;
      
      // 构建完整文件路径
      String filePath = '$saveDirectory/$randomFileName.dart';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('Data successfully saved to: $filePath');
      return filePath;
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    print('Error occurred: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成10位随机字符串作为文件名
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return randomString;
}

/// 异步函数：创建示例内容并保存到随机命名的.dart文件中（当网络请求失败时的备选方案）
Future<String> createAndSaveSampleData({String? directory}) async {
  try {
    // 生成示例内容
    String sampleContent = '''
// Generated Dart file with sample data
class SampleData {
  static const String title = "Sample API Response";
  static const String description = "This is sample data generated when network request failed";
  static const int id = 1;
  static const bool isActive = true;
  
  static Map<String, dynamic> getJsonData() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "isActive": isActive,
      "timestamp": DateTime.now().millisecondsSinceEpoch,
    };
  }
}

void main() {
  print("Sample data: \${SampleData.getJsonData()}");
}
''';

    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 确定保存目录
    String saveDirectory = directory ?? Directory.current.path;
    
    // 构建完整文件路径
    String filePath = '$saveDirectory/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(sampleContent);
    
    print('Sample data successfully saved to: $filePath');
    return filePath;
  } catch (e) {
    print('Error occurred while creating sample data: $e');
    rethrow;
  }
}

void main() async {
  // 首先尝试从网络获取数据
  String url = 'https://httpbin.org/json';
  
  try {
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('File saved at: $savedFilePath');
    
    // 验证文件是否创建成功
    File file = File(savedFilePath);
    if (await file.exists()) {
      print('File exists and contains ${await file.length()} bytes');
      // 读取并打印文件内容的前100个字符
      String content = await file.readAsString();
      print('Content preview: ${content.length > 100 ? content.substring(0, 100) + '...' : content}');
    }
  } catch (e) {
    print('Failed to fetch network data: $e');
    print('Creating sample data file instead...');
    
    // 如果网络请求失败，则创建示例数据文件
    try {
      String savedFilePath = await createAndSaveSampleData();
      print('Sample file saved at: $savedFilePath');
      
      // 验证文件是否创建成功
      File file = File(savedFilePath);
      if (await file.exists()) {
        print('Sample file exists and contains ${await file.length()} bytes');
        // 读取并打印文件内容的前100个字符
        String content = await file.readAsString();
        print('Content preview: ${content.length > 100 ? content.substring(0, 100) + '...' : content}');
      }
    } catch (sampleError) {
      print('Failed to create sample data: $sampleError');
    }
  }
}