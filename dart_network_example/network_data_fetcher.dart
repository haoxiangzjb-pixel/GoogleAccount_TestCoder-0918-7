import 'dart:io';
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 网络数据获取器类
class NetworkDataFetcher {
  /// 异步获取网络数据并保存到随机命名的.dart文件中
  /// 
  /// [url] - 要获取数据的URL
  /// [directory] - 保存文件的目录，默认为当前目录
  static Future<String> fetchAndSaveData(String url, {String directory = '.'}) async {
    try {
      print('正在从 $url 获取数据...');
      
      // 使用http包获取网络数据
      final response = await http.get(Uri.parse(url));
      
      var jsonData;
      if (response.statusCode == 200) {
        // 成功获取数据
        var data = jsonDecode(response.body);
        // 为数据添加状态信息
        jsonData = {
          'status': 'success',
          'data': data,
          'timestamp': DateTime.now().toIso8601String(),
          'url': url
        };
      } else {
        // 处理错误情况
        throw Exception('无法获取数据，状态码: ${response.statusCode}');
      }
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '$directory/$randomFileName.dart';
      
      // 将数据转换为Dart代码格式
      String dartCode = _convertDataToDartCode(jsonData);
      
      // 写入文件
      File file = File(filePath);
      await file.writeAsString(dartCode);
      
      print('数据已保存到: $filePath');
      return filePath;
    } catch (e) {
      print('保存数据时发生错误: $e');
      rethrow;
    }
  }
  
  /// 生成随机文件名
  static String _generateRandomFileName() {
    String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    Random random = Random();
    String randomString = '';
    
    for (int i = 0; i < 10; i++) {
      randomString += chars[random.nextInt(chars.length)];
    }
    
    return 'data_$randomString';
  }
  
  /// 将数据转换为Dart代码格式
  static String _convertDataToDartCode(Map<String, dynamic> data) {
    String dartCode = '''
// 从网络获取的数据
// 生成时间: ${DateTime.now().toString()}

/// 网络响应数据
class NetworkResponseData {
  final String status;
  final Map<String, dynamic> data;
  
  NetworkResponseData({
    required this.status,
    required this.data,
  });
  
  /// 从JSON创建实例
  factory NetworkResponseData.fromJson(Map<String, dynamic> json) {
    return NetworkResponseData(
      status: json['status'] ?? '',
      data: json['data'] ?? {},
    );
  }
  
  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'data': data,
    };
  }
  
  @override
  String toString() {
    return 'NetworkResponseData(status: \$status, data: \$data)';
  }
}

// 预定义的网络响应数据
const networkResponseData = NetworkResponseData(
  status: '${data['status']}',
  data: ${_formatMapForDart(data['data'])},
);

// 生成的常量数据
const Map<String, dynamic> responseData = ${_formatMapForDart(data)};
''';
    return dartCode;
  }
  
  /// 格式化Map以适应Dart语法
  static String _formatMapForDart(dynamic data) {
    if (data is Map<String, dynamic>) {
      StringBuffer buffer = StringBuffer('{');
      data.forEach((key, value) {
        buffer.write("'$key': ");
        if (value is String) {
          buffer.write("'");
          buffer.write(value);
          buffer.write("', ");
        } else if (value is int || value is double) {
          buffer.write('$value, ');
        } else if (value is bool) {
          buffer.write('$value, ');
        } else if (value is List) {
          buffer.write(_formatListForDart(value));
          buffer.write(', ');
        } else if (value is Map<String, dynamic>) {
          buffer.write(_formatMapForDart(value));
          buffer.write(', ');
        } else {
          buffer.write("'$value', ");
        }
      });
      // 移除最后的逗号和空格
      String result = buffer.toString();
      if (result.endsWith(', ')) {
        result = result.substring(0, result.length - 2);
      }
      result += '}';
      return result;
    } else if (data is List) {
      return _formatListForDart(data);
    } else {
      return "'$data'";
    }
  }
  
  /// 格式化List以适应Dart语法
  static String _formatListForDart(List<dynamic> list) {
    StringBuffer buffer = StringBuffer('[');
    for (int i = 0; i < list.length; i++) {
      dynamic value = list[i];
      if (value is String) {
        buffer.write("'$value'");
      } else if (value is int || value is double) {
        buffer.write('$value');
      } else if (value is bool) {
        buffer.write('$value');
      } else if (value is List) {
        buffer.write(_formatListForDart(value));
      } else if (value is Map<String, dynamic>) {
        buffer.write(_formatMapForDart(value));
      } else {
        buffer.write("'$value'");
      }
      
      if (i < list.length - 1) {
        buffer.write(', ');
      }
    }
    buffer.write(']');
    return buffer.toString();
  }
}

/// 主函数，用于演示如何使用NetworkDataFetcher
Future<void> main() async {
  try {
    // 使用示例
    String savedFilePath = await NetworkDataFetcher.fetchAndSaveData(
      'https://jsonplaceholder.typicode.com/posts/1',
      directory: '/workspace/dart_network_example',
    );
    
    print('成功保存数据到: $savedFilePath');
    
    // 展示如何读取保存的文件
    File file = File(savedFilePath);
    String content = await file.readAsString();
    print('\\n保存的文件内容预览:');
    print(content.substring(0, min(content.length, 500)) + '...');
  } catch (e) {
    print('发生错误: $e');
  }
}

int min(int a, int b) => a < b ? a : b;