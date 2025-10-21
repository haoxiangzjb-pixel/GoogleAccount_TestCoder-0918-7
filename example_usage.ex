# 导入我们定义的宏
defmodule Example do
  require CompileInfoMacro
  import CompileInfoMacro
  
  def sample_function do
    print_compile_info("Example usage of compile-time info macro")
    IO.puts("Function execution continues normally")
    :ok
  end
  
  def another_function do
    print_compile_info("Another example with different message")
    IO.puts("This is another function")
    :another_result
  end
end

# 调用函数以测试宏
Example.sample_function()
Example.another_function()