# Elixir 编译时信息宏

此项目包含一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 代码说明

`compile_info_macro.ex` 文件包含以下内容：

```elixir
defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏，用于打印编译时信息并将其保存到随机命名的.ex文件中
  """

  defmacro print_compile_info do
    # 获取当前时间戳
    timestamp = System.system_time(:second)
    # 生成随机数
    random_num = :rand.uniform(1000000)
    # 创建随机文件名
    filename = "compile_info_#{timestamp}_#{random_num}.ex"
    
    # 编译时信息
    compile_info = %{
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module,
      function: __CALLER__.function,
      timestamp: timestamp
    }
    
    # 打印编译时信息
    IO.puts("编译时信息:")
    IO.inspect(compile_info)
    
    # 将信息保存到随机命名的.ex文件中
    File.write(filename, "Compile Info: #{inspect(compile_info)}")
    IO.puts("编译信息已保存到文件: #{filename}")
    
    # 返回一个简单的值
    quote do
      unquote(Macro.to_string(compile_info))
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompileInfoMacro
  
  def test_function do
    CompileInfoMacro.print_compile_info()
    "测试函数执行完成"
  end
end
```

## 使用方法

1. 将 `compile_info_macro.ex` 文件添加到您的Elixir项目中
2. 在需要使用宏的模块中添加 `require CompileInfoMacro`
3. 在代码中调用 `CompileInfoMacro.print_compile_info()` 宏

## 功能说明

- 该宏在编译时执行，会获取当前文件、行号、模块和函数信息
- 将编译时信息打印到控制台
- 生成一个随机命名的.ex文件（格式为 `compile_info_{timestamp}_{random_num}.ex`）
- 将编译时信息保存到该文件中

## 示例用法

```elixir
defmodule TestApp do
  require CompileInfoMacro

  def run do
    IO.puts("运行测试应用...")
    CompileInfoMacro.print_compile_info()
    IO.puts("测试完成")
  end
end
```

## 安装 Elixir (如果需要)

如果您的系统上没有安装Elixir，可以使用以下方法之一进行安装：

### 使用包管理器 (Ubuntu/Debian)
```bash
curl -fsSL https://packages.erlang-solutions.com/ubuntu/erlang_solutions.asc | sudo apt-key add -
sudo apt update
sudo apt install esl-erlang elixir
```

### 使用 asdf 版本管理器
```bash
git clone https://github.com/asdf-vm/asdf.git ~/.asdf --branch v0.8.1
source ~/.asdf/asdf.sh
asdf plugin add elixir
asdf install elixir latest
asdf global elixir latest
```

### 使用 Homebrew (macOS)
```bash
brew install elixir
```