import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    delay(1000) // 模拟网络延迟
    return """
        {
            "message": "Hello from network request!",
            "timestamp": "${Date()}",
            "data": {
                "id": 123,
                "name": "Sample Data"
            }
        }
    """.trimIndent()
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
            fetchNetworkData()
        }
        
        println("Network request completed!")
        println("Response: $result")
        
        // 保存到随机命名的.kt文件
        val fileName = saveToRandomKtFile(result)
        println("Result saved to file: $fileName")
        
    } catch (e: Exception) {
        println("Error occurred: ${e.message}")
    }
}