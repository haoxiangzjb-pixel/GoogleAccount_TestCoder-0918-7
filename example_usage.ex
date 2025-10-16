defmodule Example do
  require CompileTimeMacro

  # 使用宏来打印编译时信息
  CompileTimeMacro.print_compile_info("这是编译时信息示例")

  def test_function do
    "这是一个测试函数"
  end
end