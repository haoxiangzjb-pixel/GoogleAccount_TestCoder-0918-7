import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用Dart内置的HttpClient来获取网络数据
    
    // 创建HttpClient实例
    final client = HttpClient();
    
    // 解析URL
    var uri = Uri.parse(url);
    
    // 发起GET请求
    var request = await client.getUrl(uri);
    var response = await request.close();
    
    if (response.statusCode == 200) {
      // 读取响应内容
      var responseBody = await response.transform(utf8.decoder).join();
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 将数据写入文件
      File file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('数据已保存到: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 使用外部http包的版本（推荐）
Future<String> fetchAndSaveNetworkDataWithHttpPackage(String url) async {
  // 注意：使用此函数需要在项目中添加 http 依赖
  // 在 pubspec.yaml 中添加: http: ^0.13.5
  
  // 由于当前环境限制，我们模拟实现
  // 实际使用时，您需要导入: import 'package:http/http.dart' as http;
  
  // 模拟网络请求响应
  String simulatedResponse = '''
// 从 $url 获取的数据
class NetworkData {
  final String url = "$url";
  final DateTime timestamp = DateTime.now();
  final String content = '''"模拟的网络响应数据"''';
  
  @override
  String toString() {
    return "URL: \$url\\nTimestamp: \$timestamp\\nContent: \$content";
  }
}
''';
  
  // 生成随机文件名
  String randomFileName = _generateRandomFileName();
  
  // 将数据写入文件
  File file = File(randomFileName);
  await file.writeAsString(simulatedResponse);
  
  print('数据已保存到: $randomFileName');
  return randomFileName;
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}_data.dart';
}

/// 使用HttpClient的完整实现示例
Future<String> fetchAndSaveNetworkDataComplete(String url) async {
  try {
    final client = HttpClient();
    var uri = Uri.parse(url);
    
    var request = await client.getUrl(uri);
    var response = await request.close();
    
    if (response.statusCode == 200) {
      var responseBody = await response.transform(utf8.decoder).join();
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 将数据写入文件
      File file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      client.close();
      print('数据已成功保存到: $randomFileName');
      return randomFileName;
    } else {
      client.close();
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

void main() async {
  // 示例使用
  try {
    // 使用示例URL获取数据（请注意：实际使用时替换为真实URL）
    String fileName = await fetchAndSaveNetworkDataComplete('https://httpbin.org/json');
    print('文件创建完成: $fileName');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}