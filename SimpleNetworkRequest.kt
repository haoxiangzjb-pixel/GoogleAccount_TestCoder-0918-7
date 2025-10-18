import kotlinx.coroutines.*
import java.io.File
import java.util.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.net.URI

fun saveToFile(content: String): String {
    // 生成随机文件名
    val randomFileName = "NetworkResponse_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    
    file.writeText(content)
    println("Data saved to file: $randomFileName")
    
    return randomFileName
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    // 使用Java的HttpClient替代ktor，以减少依赖
    val client = HttpClient.newHttpClient()
    val request = HttpRequest.newBuilder()
        .uri(URI("https://httpbin.org/json"))
        .timeout(java.time.Duration.ofSeconds(10))
        .header("Accept", "application/json")
        .GET()
        .build()
    
    try {
        val response = client.send(request, HttpResponse.BodyHandlers.ofString())
        val data = response.body()
        
        println("收到响应: ${data.take(100)}...") // 只打印前100个字符
        
        val fileName = saveToFile(data)
        
        println("完成！数据已保存到 $fileName")
    } catch (e: Exception) {
        println("错误: ${e.message}")
        val errorFileName = saveToFile("Error: ${e.message}")
        println("错误信息已保存到 $errorFileName")
    }
}