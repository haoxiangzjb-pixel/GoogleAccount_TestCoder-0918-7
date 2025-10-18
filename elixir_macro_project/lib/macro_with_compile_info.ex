defmodule MacroWithCompileInfo do
  @moduledoc """
  A module that defines a macro to print compile-time information
  and save it to a randomly named .ex file.
  """

  defmacro print_and_save_compile_info(message) do
    # 获取编译时信息
    compile_info = %{
      file: __CALLER__.file,
      module: __CALLER__.module,
      function: __CALLER__.function,
      line: __CALLER__.line,
      timestamp: DateTime.utc_now() |> DateTime.to_iso8601(),
      message: message
    }

    # 打印编译时信息
    IO.puts("Compile-time info: #{inspect(compile_info)}")

    # 生成随机文件名
    random_filename = 
      :crypto.strong_rand_bytes(16) 
      |> Base.encode16(case: :lower)
      |> Kernel.<>(".ex")

    # 准备要写入文件的内容
    file_content = 
      "### Compile-time info saved at #{compile_info.timestamp} ###\n" <>
      "File: #{compile_info.file}\n" <>
      "Module: #{inspect(compile_info.module)}\n" <>
      "Function: #{inspect(compile_info.function)}\n" <>
      "Line: #{compile_info.line}\n" <>
      "Message: #{compile_info.message}\n" <>
      "### End of compile-time info ###\n"

    # 将信息写入随机命名的.ex文件
    File.write!("#{random_filename}", file_content)
    IO.puts("Compile-time info saved to #{random_filename}")

    # 返回一个简单的值，这样宏可以在代码中使用
    quote do
      unquote(message)
    end
  end
end