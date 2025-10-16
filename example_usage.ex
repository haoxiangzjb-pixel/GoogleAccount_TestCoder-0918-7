# 引入宏模块
defmodule ExampleModule do
  require CompileInfoMacro

  # 使用宏保存编译时信息到随机命名的文件
  CompileInfoMacro.save_compile_info()

  def test_function do
    "This is a test function"
  end
end

# 创建另一个示例模块，使用指定的文件名
defmodule AnotherExample do
  require CompileInfoMacro

  # 使用宏保存编译时信息到指定文件
  CompileInfoMacro.save_compile_info("my_compile_info.ex")

  def another_function do
    "This is another test function"
  end
end