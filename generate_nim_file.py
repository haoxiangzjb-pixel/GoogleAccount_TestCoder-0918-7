import random
import string
import time

def generate_nim_macro_code():
    """生成包含宏定义的Nim代码"""
    # 生成随机文件名
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    timestamp = int(time.time() * 1000) % 1000000
    filename = f"generated_macro_{random_suffix}_{timestamp}.nim"
    
    nim_code = """import macros

# 定义一个宏，用于生成重复代码
macro repeatCode(count: static[int], codeTemplate: string): untyped =
  ## 生成指定数量的重复代码块
  result = newStmtList()
  for i in 0..<count:
    # 创建一个重复的代码块
    let stmt = newCall("echo", newStrLitNode(codeTemplate & " - iteration " & $i))
    result.add(stmt)

# 使用宏生成重复代码的示例
proc exampleUsage() =
  echo "Generating repeated code blocks..."
  repeatCode(10, "Hello from repeated code")

# 另一个使用宏的示例
proc anotherExample() =
  echo "Generating more repeated code..."
  repeatCode(5, "Another repeated line")
  
when isMainModule:
  exampleUsage()
  anotherExample()
"""
    
    # 将代码写入随机命名的文件
    with open(filename, 'w') as f:
        f.write(nim_code)
    
    print(f"Generated Nim code with macro saved to: {filename}")
    return filename

if __name__ == "__main__":
    generate_nim_macro_code()