defmodule TestModule do
  require CompileTimeMacro

  # 测试不同的消息
  CompileTimeMacro.print_compile_info("第一次调用宏")
  
  CompileTimeMacro.print_compile_info("第二次调用宏 - 带有不同消息")

  def hello do
    "Hello from TestModule"
  end
end