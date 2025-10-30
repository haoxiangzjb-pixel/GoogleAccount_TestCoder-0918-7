# Elixir 编译时信息宏

这个项目包含一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 功能

- 在编译时捕获模块信息、文件路径、行号和时间戳
- 将这些信息打印到控制台
- 生成随机命名的.ex文件并保存编译时信息
- 返回生成的文件名作为宏的结果

## 文件结构

- `compiler_info_macro.ex` - 定义宏的模块
- `example_usage.ex` - 演示如何使用宏的示例
- `test_macro.exs` - 完整的测试示例
- `compile_info_*.ex` - 随机生成的包含编译时信息的文件

## 宏的实现细节

`print_compile_time_info` 宏使用以下功能：

1. `__CALLER__` 模块获取编译时上下文信息
2. `DateTime.utc_now()` 获取当前时间
3. 生成随机文件名（格式为 `compile_info_xxxxxxxxx.ex`）
4. 将信息写入文件并打印到控制台
5. 使用 `quote` 返回文件名

## 使用方法

```elixir
defmodule ExampleModule do
  require CompilerInfoMacro

  # 使用宏来打印编译时信息并保存到文件
  file_saved = CompilerInfoMacro.print_compile_time_info()
end
```

## 示例输出

运行宏后，您将看到类似以下的输出：

```
=== 编译时信息 ===
模块: TestModule
文件: /workspace/test_macro.exs
行号: 78
编译时间: 2025-10-30 16:01:26.663037Z
随机文件名: compile_info_ndkahzct.ex
=================
信息已保存到文件: compile_info_ndkahzct.ex
```

生成的文件包含格式化的编译时信息，可用于调试或记录目的。

## 编译和运行

```bash
# 编译宏模块
elixirc compiler_info_macro.ex

# 运行使用宏的示例
elixir example_usage.ex
```