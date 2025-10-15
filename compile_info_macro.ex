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