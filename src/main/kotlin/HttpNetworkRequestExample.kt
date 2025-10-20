import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

// 使用Ktor客户端发起实际的网络请求
suspend fun fetchRealNetworkData(): String {
    val client = HttpClient()
    try {
        // 发起一个HTTP GET请求到一个公共API
        val response: HttpResponse = client.get("https://httpbin.org/get") {
            headers.append("User-Agent", "Kotlin-ktor-client")
        }
        return response.bodyAsText()
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
        // 如果网络请求失败，返回一个默认响应
        return """
            {
                "error": "Failed to fetch data",
                "message": "${e.message}",
                "timestamp": "${Date()}"
            }
        """.trimIndent()
    } finally {
        client.close()
    }
}

// 保存数据到随机命名的.kt文件
fun saveToRandomKtFile(content: String): String {
    val randomFileName = "GeneratedFile_${System.currentTimeMillis()}_${(1000..9999).random()}.kt"
    val file = File(randomFileName)
    
    file.writeText("""
        // Generated file: $randomFileName
        // Timestamp: ${Date()}
        
        package generated
        
        object NetworkData {
            const val DATA = ${content.replace("\n", "\\n")}
        }
    """.trimIndent())
    
    println("Data saved to: $randomFileName")
    return randomFileName
}

// 主函数
fun main() = runBlocking {
    println("Starting network request...")
    
    try {
        // 使用协程发起网络请求
        val result = withContext(Dispatchers.IO) {
            fetchRealNetworkData()
        }
        
        println("Network request completed!")
        println("Response length: ${result.length} characters")
        
        // 保存到随机命名的.kt文件
        val fileName = saveToRandomKtFile(result)
        println("Result saved to file: $fileName")
        
    } catch (e: Exception) {
        println("Error occurred: ${e.message}")
        e.printStackTrace()
    }
}