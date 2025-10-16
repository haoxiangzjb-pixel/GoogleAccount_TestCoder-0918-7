# 网络数据获取与保存工具

这个Dart程序包含异步函数，用于获取网络数据并将其保存到随机命名的.dart文件中。

## 功能

- `fetchAndSaveNetworkData(String url)` - 使用http包获取网络数据并保存
- `fetchAndSaveNetworkDataWithHttpClient(String url)` - 使用dart:io包获取网络数据并保存
- `_generateRandomFileName()` - 生成随机文件名

## 依赖

在使用前，请确保在`pubspec.yaml`中添加以下依赖：

```yaml
dependencies:
  http: ^0.13.5
```

## 安装和运行

1. 确保已安装Dart SDK
2. 在项目目录下运行 `dart pub get` 安装依赖
3. 运行程序 `dart network_data_fetcher.dart`

## 示例

程序会从示例API获取数据并保存到随机命名的.dart文件中。

```dart
void main() async {
  try {
    String fileName = await fetchAndSaveNetworkDataWithHttpClient('https://jsonplaceholder.typicode.com/posts/1');
    print('成功保存数据到文件: $fileName');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}
```

## 文件说明

- `network_data_fetcher.dart` - 主程序文件
- `pubspec.yaml` - 项目配置文件