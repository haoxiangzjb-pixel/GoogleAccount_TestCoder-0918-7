defmodule CompileInfoMacro do
  @moduledoc """
  一个用于在编译时收集和保存信息的宏模块
  """

  defmacro save_compile_info(filename \\ nil) do
    # 获取编译时信息
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line
    time = DateTime.utc_now() |> DateTime.to_string()
    
    # 如果没有提供文件名，则生成随机文件名
    actual_filename = 
      case filename do
        nil -> 
          random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
          "compile_info_#{random_suffix}.ex"
        name when is_binary(name) -> name
        _ -> raise ArgumentError, "Filename must be a string"
      end

    # 创建要写入文件的信息
    info_content = %{
      module: module,
      file: file,
      line: line,
      compile_time: time,
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }

    # 将信息写入文件
    File.write!(actual_filename, inspect(info_content, pretty: true))

    # 在编译时也打印信息
    IO.puts("Compile-time information saved to: #{actual_filename}")
    IO.puts("Module: #{inspect(module)}")
    IO.puts("File: #{file}")
    IO.puts("Line: #{line}")
    IO.puts("Compile time: #{time}")

    # 返回一个简单的值，因为宏必须返回有效的Elixir AST
    quote do
      unquote("Compiled with compile info saved to #{actual_filename}")
    end
  end

  @doc """
  辅助函数：获取当前时间戳用于生成文件名
  """
  def generate_timestamped_filename do
    timestamp = DateTime.utc_now() |> DateTime.to_iso8601() |> String.replace(~r/[:\.]/, "_")
    "compile_info_#{timestamp}.ex"
  end
end