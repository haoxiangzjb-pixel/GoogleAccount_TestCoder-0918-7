import random
import string
import os
from datetime import datetime

def generate_random_filename():
    """生成随机的.kt文件名"""
    letters = string.ascii_letters + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}.kt"

def create_kotlin_network_code():
    """创建包含Kotlin协程网络请求代码的字符串"""
    code = '''/**
 * 使用Kotlin协程发起网络请求
 * 
 * 示例代码展示如何使用Kotlin协程进行网络请求
 */
import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

class NetworkRequestWithCoroutines {
    
    /**
     * 使用协程发起GET请求
     */
    suspend fun makeGetRequest(url: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "Kotlin App")
            
            val response = StringBuilder()
            BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
                var line: String?
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
            }
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    /**
     * 使用协程发起POST请求
     */
    suspend fun makePostRequest(url: String, body: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "POST"
            connection.doOutput = true
            connection.setRequestProperty("Content-Type", "application/json")
            connection.setRequestProperty("User-Agent", "Kotlin App")
            
            connection.outputStream.use { outputStream ->
                outputStream.write(body.toByteArray())
            }
            
            val response = StringBuilder()
            BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
                var line: String?
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
            }
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
}

/**
 * 示例使用协程发起网络请求
 */
fun exampleUsage() = runBlocking {
    val networkClient = NetworkRequestWithCoroutines()
    
    // GET请求示例
    val getResult = async { 
        networkClient.makeGetRequest("https://httpbin.org/get") 
    }
    
    // POST请求示例
    val postData = "{\\"key\\": \\"value\\"}"
    val postResult = async { 
        networkClient.makePostRequest("https://httpbin.org/post", postData) 
    }
    
    println("GET Response: ${getResult.await().take(100)}...")
    println("POST Response: ${postResult.await().take(100)}...")
}'''
    return code

def main():
    print("使用Python生成随机命名的Kotlin文件...")
    
    # 生成随机文件名
    random_filename = generate_random_filename()
    file_path = f"/workspace/{random_filename}"
    
    # 获取Kotlin代码
    kotlin_code = create_kotlin_network_code()
    
    # 写入文件
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(kotlin_code)
    
    print(f"Kotlin协程网络请求代码已保存到: {file_path}")
    print(f"生成的文件名: {random_filename}")
    
    # 验证文件是否创建成功
    if os.path.exists(file_path):
        print("文件创建成功！")
        print(f"文件大小: {os.path.getsize(file_path)} 字节")
    else:
        print("文件创建失败！")

if __name__ == "__main__":
    main()