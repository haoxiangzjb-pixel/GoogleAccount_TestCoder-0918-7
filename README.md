# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时收集和保存信息到随机命名的.ex文件中。

## 功能特点

- 在编译时捕获文件、行号、模块、函数等信息
- 生成随机命名的.ex文件保存编译信息
- 在编译时同时打印信息到控制台

## 宏定义

`print_compile_info/1` 宏捕获以下信息：
- 文件名
- 行号
- 模块名
- 函数名
- 传递的消息
- 时间戳

## 使用方法

1. 导入 `CompileInfoMacro` 模块
2. 在代码中使用 `print_compile_info("your message")` 
3. 编译时会生成随机命名的.ex文件保存信息

## 示例

```elixir
defmodule ExampleModule do
  import CompileInfoMacro

  def example_function do
    print_compile_info("这是来自示例函数的信息")
    "处理完成"
  end
end
```

## 生成的文件

每次使用宏时，都会生成一个格式为 `compile_info_{timestamp}_{random}.ex` 的文件，包含编译时的详细信息。

## 文件列表

当前目录中生成的文件：
```bash
compile_info_*.ex
```