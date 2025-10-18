defmodule ExampleUsage do
  require MacroWithCompileInfo

  def test_function do
    MacroWithCompileInfo.print_and_save_compile_info("This is a test message from test_function")
    IO.puts("Function executed successfully")
  end

  def another_function do
    MacroWithCompileInfo.print_and_save_compile_info("This is a message from another_function")
    IO.puts("Another function executed successfully")
  end
end