import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
/// 
/// [url] - 要获取数据的网络URL
/// [directory] - 保存文件的目录路径，默认为当前工作目录
/// 返回生成的文件名
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 发起网络请求，添加适当的请求头
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'User-Agent': 'Dart Network Data Fetcher',
        'Accept': 'application/json, text/plain, */*',
      },
    );
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '$directory/$randomFileName';
      
      // 将数据写入文件
      await File(filePath).writeAsString(response.body);
      
      print('数据已成功保存到: $filePath');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成8位随机字符的文件名
  String randomString = List.generate(8, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}.dart';
}

/// 主函数示例 - 使用GitHub API
void main() async {
  print('测试从GitHub API获取数据...');
  
  try {
    String fileName = await fetchAndSaveNetworkData(
      'https://api.github.com/users/octocat',
      directory: '/workspace'
    );
    print('成功！数据已保存到: $fileName');
  } catch (e) {
    print('失败: $e');
  }
}