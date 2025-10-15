# 网络数据获取与保存程序

这个Dart程序演示了如何使用异步函数获取网络数据并将其保存到随机命名的.dart文件中。

## 文件说明

- `network_data_fetcher.dart`: 主程序文件，包含异步函数来获取网络数据并保存到随机命名的.dart文件
- `pubspec.yaml`: 项目配置文件，包含依赖项声明

## 功能说明

- `fetchAndSaveNetworkData(url)`: 异步函数，从指定URL获取数据并保存到随机命名的.dart文件
- `_generateRandomFileName()`: 生成随机文件名的辅助函数
- 使用http包进行网络请求
- 生成的文件名格式为：[10个随机字母]_data.dart

## 使用方法

1. 安装Dart SDK
2. 在项目目录中运行 `dart pub get` 安装依赖
3. 运行程序 `dart network_data_fetcher.dart`

程序会从示例API获取数据并保存到一个随机命名的.dart文件中。

## 依赖项

- http: ^0.13.5

## 注意事项

- 需要互联网连接来获取网络数据
- 生成的文件将保存在运行程序的同一目录中