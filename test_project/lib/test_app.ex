defmodule TestApp do
  require CompileInfoMacro

  def run do
    IO.puts("运行测试应用...")
    CompileInfoMacro.print_compile_info()
    IO.puts("测试完成")
  end
end