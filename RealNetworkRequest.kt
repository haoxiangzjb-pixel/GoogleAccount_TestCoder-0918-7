import kotlinx.coroutines.*
import java.io.File
import java.net.HttpURLConnection
import java.net.URL
import kotlin.random.Random

// 使用协程发起真实的网络请求
suspend fun fetchDataFromNetwork(): String = withContext(Dispatchers.IO) {
    var connection: HttpURLConnection? = null
    try {
        // 使用一个公共API进行演示，例如JSONPlaceholder
        val url = URL("https://jsonplaceholder.typicode.com/posts/1")
        connection = url.openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.connectTimeout = 5000
        connection.readTimeout = 5000
        
        val responseCode = connection.responseCode
        if (responseCode == HttpURLConnection.HTTP_OK) {
            val response = connection.inputStream.bufferedReader().readText()
            // 格式化响应数据为Kotlin代码
            """
            // 从网络获取的数据
            object NetworkData {
                const val RESPONSE_CODE = $responseCode
                val rawData = ${response.replace("\n", "").replace("\r", "")}
                
                // 示例处理函数
                fun processData(): String {
                    return "网络请求成功，响应码: $responseCode"
                }
            }
            
            // 生成时间戳
            val requestTimestamp = ${System.currentTimeMillis()}
            """.trimIndent()
        } else {
            throw Exception("HTTP请求失败，状态码: $responseCode")
        }
    } catch (e: Exception) {
        // 如果网络请求失败，返回默认内容
        """
        // 网络请求失败，使用默认数据
        object NetworkData {
            const val ERROR_MESSAGE = "${e.message}"
            val rawData = "{}"
            
            fun processData(): String {
                return "网络请求失败: ${e.message}"
            }
        }
        
        val requestTimestamp = ${System.currentTimeMillis()}
        """.trimIndent()
    } finally {
        connection?.disconnect()
    }
}

// 生成随机文件名的函数
fun generateRandomFileName(): String {
    val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    val randomName = (1..12).map { chars[Random.nextInt(chars.length)] }.joinToString("")
    return "${randomName}.kt"
}

// 保存内容到文件的函数
fun saveToFile(content: String, fileName: String) {
    val file = File(fileName)
    file.writeText(content)
    println("文件已保存到: ${file.absolutePath}")
}

fun main() = runBlocking {
    println("开始网络请求...")
    
    try {
        // 发起网络请求
        val data = withTimeout(10000) { // 设置10秒超时
            fetchDataFromNetwork()
        }
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        println("生成的随机文件名: $randomFileName")
        
        // 保存数据到随机命名的.kt文件
        saveToFile(data, randomFileName)
        
        println("网络请求完成，数据已保存到随机命名的.kt文件中。")
        
        // 显示生成的文件内容预览
        println("\n生成的文件内容预览:")
        println("================================")
        println(data)
        println("================================")
        
    } catch (e: TimeoutCancellationException) {
        println("网络请求超时: ${e.message}")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}