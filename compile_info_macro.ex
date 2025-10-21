defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏来打印编译时信息并将其保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(message) do
    # 获取编译时信息
    file = __CALLER__.file
    line = __CALLER__.line
    module = __CALLER__.module
    function = elem(__CALLER__.function || {:unknown, 0}, 0)
    
    # 创建编译时信息字符串
    compile_info = %{
      file: file,
      line: line,
      module: module,
      function: function,
      message: message,
      timestamp: DateTime.utc_now() |> DateTime.to_string()
    }
    
    # 打印编译时信息到控制台
    IO.puts("Compile-time Info:")
    IO.puts("File: #{inspect(compile_info.file)}")
    IO.puts("Line: #{inspect(compile_info.line)}")
    IO.puts("Module: #{inspect(compile_info.module)}")
    IO.puts("Function: #{inspect(compile_info.function)}")
    IO.puts("Message: #{inspect(compile_info.message)}")
    IO.puts("Timestamp: #{inspect(compile_info.timestamp)}")
    IO.puts("---")
    
    # 生成随机文件名
    random_suffix = :rand.uniform(1_000_000) |> Integer.to_string()
    filename = "compile_info_#{random_suffix}.ex"
    
    # 将信息保存到随机命名的文件中
    File.write!(filename, """
    # Compile-time Info - Generated at #{compile_info.timestamp}
    %{
      file: #{inspect(compile_info.file)},
      line: #{inspect(compile_info.line)},
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)},
      message: #{inspect(compile_info.message)},
      timestamp: #{inspect(compile_info.timestamp)}
    }
    """)
    
    IO.puts("Compile-time info saved to: #{filename}")
    
    # 返回原始表达式，这样宏不会影响实际的代码执行
    quote do
      unquote(message)
    end
  end
end

# 示例使用
defmodule TestModule do
  import CompileInfoMacro
  
  def test_function do
    print_compile_info("This is a test message")
    "Hello, World!"
  end
end