import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

val client = HttpClient {
    expectSuccess = true
}

suspend fun fetchData(): String {
    return try {
        val response: HttpResponse = client.get("https://httpbin.org/json")
        response.bodyAsText()
    } catch (e: Exception) {
        "Error: ${e.message}"
    }
}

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
    
    val data = fetchData()
    
    println("收到响应: ${data.take(100)}...") // 只打印前100个字符
    
    val fileName = saveToFile(data)
    
    println("完成！数据已保存到 $fileName")
    
    client.close()
}