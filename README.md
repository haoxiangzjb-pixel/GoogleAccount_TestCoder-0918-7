# Elixir 编译时信息宏

这个项目包含一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 宏定义

`CompileTimeMacro.print_compile_info/1` 宏在编译时执行以下操作：

1. 获取当前时间作为编译时间
2. 获取调用宏的文件名和行号
3. 生成一个随机文件名
4. 将编译时信息写入随机命名的.ex文件
5. 在编译时打印信息到控制台

## 使用方法

```elixir
defmodule Example do
  require CompileTimeMacro

  # 使用宏来打印编译时信息
  CompileTimeMacro.print_compile_info("这是编译时信息示例")

  def test_function do
    "这是一个测试函数"
  end
end
```

## 功能说明

- 宏在编译时执行，而不是运行时
- 生成的文件包含以下信息：
  - 自定义消息
  - 编译时间
  - 源文件路径
  - 行号
  - 生成的随机文件名
- 每次调用宏都会生成一个新的随机命名文件

## 文件说明

- `compile_time_macro.ex` - 包含宏定义的文件
- `example_usage.ex` - 示例用法文件
- `test_macro.ex` - 测试宏的文件
- `*.ex` - 由宏生成的随机命名文件