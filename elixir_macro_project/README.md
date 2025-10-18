# Elixir Macro with Compile-time Information

This project demonstrates an Elixir macro that prints compile-time information and saves it to a randomly named `.ex` file.

## Macro Implementation

The `MacroWithCompileInfo` module defines a macro `print_and_save_compile_info/1` that:

1. Collects compile-time information using `__CALLER__`
2. Prints the information to the console
3. Saves the information to a randomly named `.ex` file
4. Returns the input message for use in the calling code

## Code

The implementation is in `lib/macro_with_compile_info.ex`:

```elixir
defmodule MacroWithCompileInfo do
  @moduledoc """
  A module that defines a macro to print compile-time information
  and save it to a randomly named .ex file.
  """

  defmacro print_and_save_compile_info(message) do
    # 获取编译时信息
    compile_info = %{
      file: __CALLER__.file,
      module: __CALLER__.module,
      function: __CALLER__.function,
      line: __CALLER__.line,
      timestamp: DateTime.utc_now() |> DateTime.to_iso8601(),
      message: message
    }

    # 打印编译时信息
    IO.puts("Compile-time info: #{inspect(compile_info)}")

    # 生成随机文件名
    random_filename = 
      :crypto.strong_rand_bytes(16) 
      |> Base.encode16(case: :lower)
      |> Kernel.<>(".ex")

    # 准备要写入文件的内容
    file_content = 
      "### Compile-time info saved at #{compile_info.timestamp} ###\n" <>
      "File: #{compile_info.file}\n" <>
      "Module: #{inspect(compile_info.module)}\n" <>
      "Function: #{inspect(compile_info.function)}\n" <>
      "Line: #{compile_info.line}\n" <>
      "Message: #{compile_info.message}\n" <>
      "### End of compile-time info ###\n"

    # 将信息写入随机命名的.ex文件
    File.write!("#{random_filename}", file_content)
    IO.puts("Compile-time info saved to #{random_filename}")

    # 返回一个简单的值，这样宏可以在代码中使用
    quote do
      unquote(message)
    end
  end
end
```

## Usage Example

The `lib/example_usage.ex` file shows how to use the macro:

```elixir
defmodule ExampleUsage do
  require MacroWithCompileInfo

  def test_function do
    MacroWithCompileInfo.print_and_save_compile_info("This is a test message from test_function")
    IO.puts("Function executed successfully")
  end

  def another_function do
    MacroWithCompileInfo.print_and_save_compile_info("This is a message from another_function")
    IO.puts("Another function executed successfully")
  end
end
```

## How It Works

When the code is compiled:

1. The macro captures information about where it's called (file, module, function, line)
2. It generates a random filename using `:crypto.strong_rand_bytes/1` and `Base.encode16/2`
3. It writes the compile-time information to the randomly named file
4. It prints the same information to the console

## Requirements

To run this code, you'll need Elixir installed (version 1.14 or higher).

## Installation

1. Install Elixir
2. Run `mix deps.get` (though this project has no dependencies)
3. Compile with `mix compile`
4. Run tests or examples as needed

## Files Created

- `lib/macro_with_compile_info.ex` - The macro implementation
- `lib/example_usage.ex` - Example usage of the macro
- `mix.exs` - Mix project configuration
- Randomly named `.ex` files containing compile-time information