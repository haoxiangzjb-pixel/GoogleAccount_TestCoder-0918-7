import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun performNetworkRequest(): String {
    println("开始网络请求...")
    delay(1000) // 模拟网络延迟
    val responses = listOf(
        "HTTP GET request successful",
        "Data fetched from API",
        "Response: {\"status\": \"ok\", \"data\": [1, 2, 3]}",
        "Server responded with 200 OK"
    )
    return responses[Random().nextInt(responses.size)]
}

// 主函数
fun main() = runBlocking {
    println("启动协程进行网络请求...")
    
    // 使用协程发起网络请求
    val result = withContext(Dispatchers.IO) {
        performNetworkRequest()
    }
    
    println("网络请求结果: $result")
    
    // 生成随机文件名
    val randomFileName = "network_result_${System.currentTimeMillis()}.kt"
    
    // 将结果保存到随机命名的.kt文件中
    val fileContent = """
        // 网络请求结果
        val networkResult = "$result"
        
        fun printResult() {
            println("网络请求结果: $networkResult")
        }
        
        fun main() {
            printResult()
        }
    """.trimIndent()
    
    File(randomFileName).writeText(fileContent)
    
    println("结果已保存到文件: $randomFileName")
}