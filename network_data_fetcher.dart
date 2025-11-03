import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    // 导入 http 包来获取网络数据
    // 注意：在实际项目中需要在 pubspec.yaml 中添加 http: ^0.13.5 依赖
    var httpClient = HttpClient();
    var request = await httpClient.getUrl(Uri.parse(url));
    var response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: HTTP ${response.statusCode}');
    }
    
    var responseBody = await response.transform(utf8.decoder).join();
    httpClient.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 确定保存目录
    String saveDirectory = directory ?? Directory.current.path;
    
    // 创建完整文件路径
    String filePath = '$saveDirectory/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $filePath');
    return filePath;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  StringBuffer stringBuffer = StringBuffer();
  
  // 生成8个字符的随机名称
  for (int i = 0; i < 8; i++) {
    stringBuffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return stringBuffer.toString();
}

/// 示例使用函数
Future<void> main() async {
  try {
    // 示例：获取 JSONPlaceholder API 的数据
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('成功获取并保存数据到文件: $savedFilePath');
  } catch (e) {
    print('执行失败: $e');
  }
}