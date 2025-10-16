import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 获取网络数据并保存到随机命名的.dart文件中的异步函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用 http 包获取网络数据
    http.Response response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 获取响应体
      String responseBody = response.body;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 创建文件并写入数据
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

/// 使用 dart:io HttpClient 的版本
Future<String> fetchAndSaveNetworkDataWithHttpClient(String url) async {
  var client = HttpClient();
  try {
    var request = await client.getUrl(Uri.parse(url));
    var response = await request.close();
    
    if (response.statusCode == 200) {
      // 读取响应数据
      var responseBody = await response.transform(utf8.decoder).join();
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 创建文件并写入数据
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
  } finally {
    client.close();
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成8位随机字符串
  for (int i = 0; i < 8; i++) {
    int randomInt = random.nextInt(36); // 0-9, a-z
    if (randomInt < 10) {
      randomString += randomInt.toString();
    } else {
      randomString += String.fromCharCode(97 + randomInt - 10); // a-z
    }
  }
  
  return '${randomString}_data.dart';
}

/// 示例使用方法
void main() async {
  // 示例：获取一个公共API的数据
  try {
    // 使用示例API获取数据
    String fileName = await fetchAndSaveNetworkDataWithHttpClient('https://jsonplaceholder.typicode.com/posts/1');
    print('成功保存数据到文件: $fileName');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}