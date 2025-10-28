# Dart 网络数据获取器

这是一个Dart程序，用于异步获取网络数据并将其保存到随机命名的.dart文件中。

## 功能特点

- 异步获取网络数据
- 生成随机文件名保存数据
- 将网络数据转换为Dart代码格式
- 支持自定义保存目录

## 安装依赖

在运行此程序之前，您需要安装Dart SDK并获取依赖包：

```bash
# 安装Dart SDK (如果尚未安装)
# 参考: https://dart.dev/get-dart

# 获取依赖包
dart pub get
```

## 使用方法

```dart
import 'network_data_fetcher.dart';

void main() async {
  try {
    // 获取网络数据并保存到随机命名的.dart文件
    String savedFilePath = await NetworkDataFetcher.fetchAndSaveData(
      'https://jsonplaceholder.typicode.com/posts/1',
      directory: './output', // 可选：指定保存目录，默认为当前目录
    );
    
    print('数据已保存到: $savedFilePath');
  } catch (e) {
    print('发生错误: $e');
  }
}
```

## 代码说明

- `fetchAndSaveData()` - 主要的异步函数，用于获取网络数据并保存
- `_generateRandomFileName()` - 生成随机文件名
- `_convertDataToDartCode()` - 将获取的数据转换为Dart代码格式
- `_formatMapForDart()` 和 `_formatListForDart()` - 格式化数据以适应Dart语法

## 依赖

- `http` - 用于网络请求
- `dart:io` - 用于文件操作
- `dart:convert` - 用于JSON编码/解码
- `dart:math` - 用于生成随机数

## 示例输出

程序会生成一个随机命名的.dart文件，其中包含：

- 从网络获取的数据
- 一个NetworkResponseData类定义
- 预定义的常量数据

## 注意事项

- 确保网络连接正常
- 检查目标目录是否有写入权限
- 错误处理已包含在函数中