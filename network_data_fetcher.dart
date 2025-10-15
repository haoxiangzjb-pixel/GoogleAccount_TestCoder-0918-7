import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包获取网络数据
    http.Response response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    String responseBody = response.body;
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据写入.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('Data successfully saved to: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('Error occurred: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成10个随机字符作为文件名
  for (int i = 0; i < 10; i++) {
    int randomChar = random.nextInt(26) + 65; // A-Z (ASCII 65-90)
    randomString += String.fromCharCode(randomChar);
  }
  
  return '${randomString.toLowerCase()}_data.dart';
}

void main() async {
  // 示例：获取一个公开API的数据并保存
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('File created: $fileName');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}