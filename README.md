# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时捕获和保存信息。

## 功能

- `print_compile_info/1` 宏会在编译时捕获以下信息：
  - 文件名
  - 行号
  - 模块名
  - 函数名
  - 自定义消息
  - 时间戳

- 将捕获的信息打印到控制台
- 将信息保存到随机命名的 `.ex` 文件中

## 文件说明

- `compile_info_macro.ex` - 包含宏定义的主文件
- `example_usage.ex` - 演示如何使用宏的示例文件
- `compile_info_*.ex` - 随机命名的输出文件（每次运行都会生成新的文件）

## 使用方法

1. 编译宏定义文件：
   ```bash
   elixirc compile_info_macro.ex
   ```

2. 运行使用宏的文件：
   ```bash
   elixir example_usage.ex
   ```

## 工作原理

宏使用 Elixir 的 `__CALLER__` 机制在编译时获取上下文信息，并使用 `:rand.uniform/1` 生成随机数来创建唯一的文件名。信息以 Elixir map 格式保存到文件中。