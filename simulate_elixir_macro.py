import random
import string
import datetime
import os

def generate_random_filename(extension=".ex"):
    """生成随机文件名"""
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"compile_info_{random_suffix}{extension}"

def print_compile_time_info(message):
    """模拟Elixir宏打印编译时信息并保存到随机命名的.ex文件中"""
    
    # 生成随机文件名
    filename = generate_random_filename()
    
    # 获取当前时间
    timestamp = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    
    # 编译时信息
    compile_info = {
        "message": message,
        "timestamp": timestamp,
        "file": __file__,
        "line": 20,  # 模拟行号
        "function": "print_compile_time_info"
    }
    
    # 打印编译时信息
    print("编译时信息:")
    print(f"  消息: {compile_info['message']}")
    print(f"  时间戳: {compile_info['timestamp']}")
    print(f"  文件: {compile_info['file']}")
    print(f"  行号: {compile_info['line']}")
    print(f"  函数: {compile_info['function']}")
    
    # 将信息保存到随机命名的文件中
    file_content = f'''# 编译时信息文件
# 生成时间: {compile_info["timestamp"]}

{{
  message: {repr(compile_info["message"])},
  file: {repr(compile_info["file"])},
  line: {compile_info["line"]},
  function: {repr(compile_info["function"])},
  timestamp: {repr(compile_info["timestamp"])}
}}
'''
    
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(file_content)
    
    print(f"编译时信息已保存到: {filename}")
    
    return message

# 模拟使用宏
if __name__ == "__main__":
    result = print_compile_time_info("这是一个测试消息")
    print(f"宏返回值: {result}")