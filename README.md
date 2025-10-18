# Elixir 宏示例：打印编译时信息并保存到文件

这个项目演示了如何定义一个Elixir宏来打印编译时信息，并将这些信息保存到随机命名的.ex文件中。

## 宏的功能

`print_and_save_compile_info/1` 宏可以：

1. 在编译时捕获上下文信息（文件名、行号、模块、函数等）
2. 打印编译时信息到控制台
3. 将编译时信息保存到随机命名的.ex文件中
4. 文件名格式为：`compile_info_{timestamp}_{random_suffix}.ex`

## 编译时信息包括：

- `message`: 传递给宏的消息
- `file`: 源文件路径
- `line`: 源代码行号
- `module`: 当前模块
- `function`: 当前函数
- `timestamp`: 时间戳

## 使用方法

```elixir
defmodule TestModule do
  require MacroDebug

  # 使用宏
  MacroDebug.print_and_save_compile_info("这是编译时信息")

  def test_function do
    :ok
  end
end
```

运行后，您将看到编译时信息输出到控制台，并在 `/workspace/` 目录下生成一个随机命名的.ex文件，其中包含编译时捕获的所有信息。

## 技术细节

- 使用 `__CALLER__` 获取编译时上下文信息
- 使用 `Macro.escape/1` 确保复杂数据结构可以安全地插入AST
- 使用 `quote bind_quoted:` 将变量绑定到生成的代码中
- 文件操作在运行时执行，而信息收集在编译时进行