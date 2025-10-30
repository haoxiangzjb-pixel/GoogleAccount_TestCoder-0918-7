defmodule ExampleUsage do
  require CompilerInfoMacro

  # 使用宏来打印编译时信息并保存到随机命名的文件中
  file_saved = CompilerInfoMacro.print_compile_time_info()

  def get_saved_file do
    # 这个函数返回保存信息的文件名
    unquote(file_saved)
  end
end

# 输出保存的文件名
IO.puts("宏返回的文件名: #{ExampleUsage.get_saved_file()}")