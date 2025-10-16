defmodule CompileTimeMacro do
  defmacro print_compile_info(message) do
    # 获取编译时的时间信息
    compile_time = DateTime.utc_now()
    file = __CALLER__.file
    line = __CALLER__.line
    
    # 创建随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
    filename = "#{random_name}.ex"
    
    # 准备要写入的信息
    info = %{
      message: message,
      compile_time: compile_time,
      file: file,
      line: line,
      random_filename: filename
    }
    
    # 将信息转换为字符串
    content = """
    # 编译时信息
    # 消息: #{inspect(info.message)}
    # 编译时间: #{inspect(info.compile_time)}
    # 源文件: #{info.file}
    # 行号: #{info.line}
    # 随机文件名: #{info.random_filename}
    """
    
    # 将信息写入随机命名的文件
    File.write!(filename, content)
    
    # 在编译时打印信息
    IO.puts("编译时信息 - 消息: #{message}, 编译时间: #{compile_time}, 文件: #{file}:#{line}, 输出文件: #{filename}")
    
    # 返回一个简单的值
    quote do
      unquote(message)
    end
  end
end