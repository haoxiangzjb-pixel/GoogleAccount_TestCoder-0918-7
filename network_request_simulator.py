import asyncio
import aiohttp
import json
import random
import string
import os

async def fetch_data():
    """模拟使用协程发起网络请求"""
    url = "https://httpbin.org/get"
    try:
        async with aiohttp.ClientSession() as session:
            async with session.get(url) as response:
                data = await response.text()
                return data
    except Exception as e:
        print(f"网络请求失败: {e}")
        return None

def generate_random_filename():
    """生成随机的.kt文件名"""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    timestamp = str(int(asyncio.get_event_loop().time() * 1000000))
    return f"response_{timestamp}_{random_string}.kt"

async def main():
    print("使用协程发起网络请求...")
    
    # 发起网络请求
    response_data = await fetch_data()
    
    if response_data:
        print("网络请求成功，响应内容:")
        print(response_data)
        
        # 生成随机文件名
        filename = generate_random_filename()
        
        # 将响应数据保存到随机命名的.kt文件中
        with open(filename, 'w', encoding='utf-8') as f:
            f.write('// 网络请求响应数据\n')
            f.write(f'/*\n{response_data}\n*/\n')
            f.write('\nclass NetworkResponse {\n')
            f.write('    // 响应数据已保存\n')
            f.write('}\n')
        
        print(f"响应数据已保存到文件: {filename}")
        print(f"文件路径: {os.path.abspath(filename)}")
    else:
        print("无法获取网络响应数据")

if __name__ == "__main__":
    asyncio.run(main())