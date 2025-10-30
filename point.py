import uuid
import json
from dataclasses import dataclass
from typing import Tuple

# 使用dataclass定义坐标点类（类似Scala的case class）
@dataclass
class Point:
    x: float
    y: float
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def to_dict(self):
        return {"x": self.x, "y": self.y}

# 创建一个坐标点实例
point = Point(3.5, 7.2)

# 生成随机文件名
random_file_name = f"point_{str(uuid.uuid4())[:8]}.txt"

# 将坐标点信息保存到随机命名的文件中
with open(random_file_name, 'w') as file:
    file.write(str(point))
    
print(f"坐标点已保存到文件: {random_file_name}")
print(f"坐标点信息: {point}")

# 同时也保存为JSON格式
json_file_name = f"point_{str(uuid.uuid4())[:8]}.json"
with open(json_file_name, 'w') as file:
    json.dump(point.to_dict(), file)
    
print(f"坐标点已保存到JSON文件: {json_file_name}")