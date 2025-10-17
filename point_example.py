import json
import uuid
from dataclasses import dataclass
from typing import Tuple

# 使用dataclass定义一个类来表示坐标点（类似Scala的case class）
@dataclass
class Point:
    x: float
    y: float
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def to_dict(self):
        return {"x": self.x, "y": self.y}

def save_point_to_random_file(point: Point):
    # 生成随机文件名
    random_filename = f"point_{str(uuid.uuid4())[:8]}.txt"
    
    # 将坐标点信息保存到文件中
    with open(random_filename, 'w') as file:
        file.write(str(point))
    
    print(f"坐标点 {point} 已保存到文件: {random_filename}")
    return random_filename

# 创建一个坐标点实例
point = Point(3.5, 4.2)

# 保存到随机命名的文件
filename = save_point_to_random_file(point)