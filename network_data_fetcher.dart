import 'dart:io';
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    print('正在获取网络数据: $url');
    
    // 发送HTTP GET请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 数据获取成功
      String data = response.body;
      
      // 生成随机文件名
      String randomFileName = generateRandomFileName();
      
      // 将数据保存到随机命名的.dart文件中
      File file = File(randomFileName);
      await file.writeAsString(data);
      
      print('数据已保存到: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成10位随机字符作为文件名
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}.dart';
}

/// 主函数 - 演示用法
void main() async {
  // 示例URL - 您可以替换为任何有效的URL
  String exampleUrl = 'https://httpbin.org/json';
  
  try {
    String fileName = await fetchAndSaveNetworkData(exampleUrl);
    print('成功保存数据到文件: $fileName');
  } catch (e) {
    print('操作失败: $e');
  }
}