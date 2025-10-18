import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

@OptIn(DelicateCoroutinesApi::class)
suspend fun main() {
    // 创建HTTP客户端
    val client = HttpClient {
        expectSuccess = true
    }

    try {
        // 发起网络请求
        println("发起网络请求...")
        val response: String = client.get("https://httpbin.org/json").bodyAsText()
        println("请求成功，响应长度: ${response.length} 字符")

        // 生成随机文件名
        val randomFileName = "Response_${UUID.randomUUID()}.kt"
        val file = File(randomFileName)

        // 将响应内容写入随机命名的.kt文件
        file.writeText("// 网络请求响应内容\nval responseContent = \"\"\"\n$response\n\"\"\"")

        println("响应内容已保存到文件: $randomFileName")
        println("文件大小: ${file.length()} 字节")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    } finally {
        client.close()
    }
}