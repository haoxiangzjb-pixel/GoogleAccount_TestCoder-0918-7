# 重新定义宏（在单个文件中用于测试）
defmodule CompilerInfoMacro do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info do
    # 获取当前时间信息
    compile_time = DateTime.utc_now()
    module_info = __CALLER__.module
    file_info = __CALLER__.file
    line_info = __CALLER__.line

    # 生成随机文件名
    random_name = generate_random_filename()
    
    # 编译时信息
    info = %{
      compile_time: compile_time,
      module: module_info,
      file: file_info,
      line: line_info,
      random_file: random_name
    }

    # 打印信息到控制台
    IO.puts("=== 编译时信息 ===")
    IO.puts("模块: #{inspect(module_info)}")
    IO.puts("文件: #{file_info}")
    IO.puts("行号: #{line_info}")
    IO.puts("编译时间: #{DateTime.to_string(compile_time)}")
    IO.puts("随机文件名: #{random_name}")
    IO.puts("=================")

    # 将信息保存到随机命名的文件中
    content = """
    # 编译时信息
    # 生成时间: #{DateTime.to_string(compile_time)}
    # 源文件: #{file_info}:#{line_info}
    # 模块: #{inspect(module_info)}

    %{
      compile_time: #{inspect(compile_time)},
      module: #{inspect(module_info)},
      file: #{inspect(file_info)},
      line: #{inspect(line_info)},
      random_file: #{inspect(random_name)}
    }
    """

    # 写入文件
    File.write!(random_name, content)
    IO.puts("信息已保存到文件: #{random_name}")

    # 宏的返回值，这里返回一个简单的值
    quote do
      unquote(Map.get(info, :random_file))
    end
  end

  defp generate_random_filename do
    # 生成随机字符串
    random_string = 
      1..8
      |> Enum.map(fn _ -> Enum.random(?a..?z) end)
      |> List.to_string()
    
    # 创建文件名
    "compile_info_#{random_string}.ex"
  end
end

# 测试宏
defmodule TestModule do
  require CompilerInfoMacro

  # 使用宏来打印编译时信息并保存到随机命名的文件中
  file_saved = CompilerInfoMacro.print_compile_time_info()

  def get_saved_file do
    # 这个函数返回保存信息的文件名
    unquote(file_saved)
  end
end

# 输出保存的文件名
IO.puts("宏返回的文件名: #{TestModule.get_saved_file()}")

# 创建另一个模块来展示宏的多次使用
defmodule AnotherTestModule do
  require CompilerInfoMacro

  # 再次使用宏，这将生成另一个随机命名的文件
  another_file = CompilerInfoMacro.print_compile_time_info()

  def get_another_file do
    unquote(another_file)
  end
end

IO.puts("第二个宏返回的文件名: #{AnotherTestModule.get_another_file()}")