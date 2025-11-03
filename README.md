# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 功能

- 定义了一个名为 `print_compile_time_info/1` 的宏
- 在编译时捕获以下信息：
  - 文件路径
  - 当前模块
  - 当前函数
  - 行号
  - 用户提供的消息
  - 时间戳
- 将编译时信息打印到控制台
- 将信息保存到随机命名的.ex文件中（使用时间戳和随机数生成文件名）

## 实现细节

宏定义在 `CompilerInfoMacro` 模块中：

```elixir
defmacro print_compile_time_info(message) do
  # 获取当前时间戳用于随机命名
  timestamp = System.system_time(:second)
  random_suffix = :rand.uniform(10000)
  filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

  # 编译时信息
  compile_info = %{
    file: __CALLER__.file,
    module: __CALLER__.module,
    function: __CALLER__.function,
    line: __CALLER__.line,
    message: message,
    timestamp: DateTime.utc_now()
  }

  # 打印编译时信息
  IO.puts("编译时信息:")
  # ... 更多打印语句

  # 将信息保存到随机命名的文件中
  # ...
end
```

## 使用方法

```elixir
defmodule MyModule do
  require CompilerInfoMacro

  def my_function do
    CompilerInfoMacro.print_compile_time_info("这是一个测试消息")
    :ok
  end
end
```

或者导入后使用：

```elixir
defmodule MyModule do
  import CompilerInfoMacro

  def my_function do
    print_compile_time_info("这是一个测试消息")
    :ok
  end
end
```

## 测试

项目包含两个示例文件：
1. `compiler_info_macro.ex` - 基本示例
2. `test_macro_usage.ex` - 更复杂的使用示例

运行示例：
```bash
elixir compiler_info_macro.ex
elixir test_macro_usage.ex
```

每次运行都会生成新的随机命名的.ex文件，其中包含编译时捕获的信息。