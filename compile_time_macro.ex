defmodule CompileTimeMacro do
  @moduledoc """
  模块定义了一个宏，用于在编译时打印信息并保存到随机命名的.ex文件中。
  """

  defmacro print_and_save_info(message) do
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
    filename = "#{random_name}.ex"
    
    # 编译时打印信息
    IO.puts("编译时信息: #{inspect(message)}")
    
    # 准备要保存的内容
    content = """
    # 编译时生成的文件
    # 生成时间: #{DateTime.utc_now() |> DateTime.to_string()}
    # 原始消息: #{inspect(message)}
    
    defmodule GeneratedModule_#{random_name} do
      @doc "这是在编译时通过宏生成的模块"
      def get_message, do: #{inspect(message)}
      def get_generation_time, do: "#{DateTime.utc_now() |> DateTime.to_string()}"
    end
    """
    
    # 将信息保存到随机命名的文件中
    File.write!(filename, content)
    IO.puts("信息已保存到文件: #{filename}")
    
    # 返回宏的AST
    quote do
      unquote(message)
    end
  end
  
  # 辅助函数：用于在编译时记录更多详细信息
  defmacro log_compilation_info(description, value) do
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
    filename = "#{random_name}.ex"
    
    # 获取当前模块和函数信息
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line
    
    # 编译时打印信息
    IO.puts("编译时日志 - #{description}: #{inspect(value)}")
    IO.puts("模块: #{inspect(module)}")
    IO.puts("文件: #{file}")
    IO.puts("行号: #{line}")
    
    # 准备要保存的内容
    content = """
    # 编译时生成的详细日志文件
    # 生成时间: #{DateTime.utc_now() |> DateTime.to_string()}
    # 文件: #{file}
    # 行号: #{line}
    # 模块: #{inspect(module)}
    
    defmodule LogModule_#{random_name} do
      @doc "编译时日志信息"
      def description, do: #{inspect(description)}
      def value, do: #{inspect(value)}
      def module, do: #{inspect(module)}
      def file, do: #{inspect(file)}
      def line, do: #{inspect(line)}
      def generation_time, do: "#{DateTime.utc_now() |> DateTime.to_string()}"
    end
    """
    
    # 将信息保存到随机命名的文件中
    File.write!(filename, content)
    IO.puts("详细日志已保存到文件: #{filename}")
    
    # 返回宏的AST
    quote do
      unquote(value)
    end
  end
end

# 使用示例
defmodule TestModule do
  import CompileTimeMacro
  
  # 使用宏打印并保存信息
  print_and_save_info("Hello from compile time!")
  
  # 使用宏记录编译信息
  log_compilation_info("测试值", 42)
  
  def test_function do
    "运行时函数"
  end
end