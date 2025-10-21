import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import kotlin.random.Random

/**
 * 示例：使用Kotlin协程发起网络请求并保存到随机命名的.kt文件中
 */
suspend fun main() {
    // 创建HTTP客户端
    val client = HttpClient()
    
    try {
        // 使用协程发起网络请求
        val response = client.get("https://httpbin.org/json") {
            headers.append("User-Agent", "Kotlin Coroutines Example")
        }
        
        val responseBody = response.bodyAsText()
        println("响应状态: ${response.status}")
        println("响应内容: $responseBody")
        
        // 生成随机文件名
        val randomFileName = generateRandomKotlinFileName()
        
        // 将响应内容保存到随机命名的.kt文件中
        saveResponseToFile(randomFileName, responseBody)
        
        println("响应已保存到文件: $randomFileName")
        
    } catch (e: Exception) {
        println("请求失败: ${e.message}")
    } finally {
        client.close()
    }
}

/**
 * 生成随机的Kotlin文件名
 */
fun generateRandomKotlinFileName(): String {
    val randomString = (1..10).map { ('a'..'z').random() }.joinToString("")
    return "/workspace/src/main/kotlin/response_${randomString}.kt"
}

/**
 * 将响应内容保存到文件
 */
fun saveResponseToFile(fileName: String, content: String) {
    val file = File(fileName)
    file.writeText("// 网络请求响应数据\n// 请求时间: ${java.time.LocalDateTime.now()}\n\nval responseJson = \"\"\"\n$content\n\"\"\"")
}