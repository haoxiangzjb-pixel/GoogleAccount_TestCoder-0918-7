import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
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
      
      client.close();
      print('数据已保存到: $randomFileName');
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

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}_data.dart';
}

void main() async {
  // 示例使用
  try {
    // 使用示例URL获取数据（请注意：实际使用时替换为真实URL）
    String fileName = await fetchAndSaveNetworkData('https://httpbin.org/json');
    print('文件创建完成: $fileName');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}