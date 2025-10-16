# Elixir 编译时信息宏

这个项目包含一个Elixir宏，用于在编译时收集和保存编译信息到文件中。

## 功能

- `save_compile_info/1` 宏收集以下编译时信息：
  - 模块名称
  - 文件路径
  - 行号
  - 编译时间
  - 节点名称
  - Elixir版本
  - OTP版本

## 用法

```elixir
defmodule ExampleModule do
  require CompileInfoMacro

  # 使用宏保存编译时信息到随机命名的文件
  CompileInfoMacro.save_compile_info()

  def test_function do
    "This is a test function"
  end
end

defmodule AnotherExample do
  require CompileInfoMacro

  # 使用宏保存编译时信息到指定文件
  CompileInfoMacro.save_compile_info("my_compile_info.ex")

  def another_function do
    "This is another test function"
  end
end
```

## 实现细节

- 当没有提供文件名时，宏会生成一个随机的文件名（例如 `compile_info_c048e4afef8d7d88.ex`）
- 当提供了文件名时，信息将保存到指定的文件中
- 编译时会打印收集到的信息到控制台
- 信息以Elixir映射格式保存到文件中，便于后续读取和解析

## 文件说明

- `compile_info_macro.ex` - 包含宏定义的主模块
- `example_usage.ex` - 演示如何使用宏的示例模块
- 随机命名的 `.ex` 文件 - 由宏在编译时生成的编译信息文件
- `my_compile_info.ex` - 使用指定文件名生成的编译信息文件