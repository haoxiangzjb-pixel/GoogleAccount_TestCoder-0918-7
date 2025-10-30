import kotlinx.coroutines.*
import java.io.File

// 使用协程发起网络请求的示例
suspend fun performNetworkRequest(): String {
    println("发起网络请求...")
    delay(1000) // 模拟网络延迟
    return "网络请求完成，返回数据"
}

fun main() = runBlocking {
    println("开始执行协程网络请求...")
    
    // 在IO调度器中执行网络请求
    val result = withContext(Dispatchers.IO) {
        performNetworkRequest()
    }
    
    println("获取结果: $result")
    
    // 生成随机文件名并保存结果
    val timestamp = System.currentTimeMillis()
    val randomFileName = "network_request_result_${timestamp}.kt"
    
    val fileContent = """
        // 网络请求结果
        val networkResult = "$result"
        
        fun displayResult() {
            println("保存的网络请求结果: $networkResult")
        }
        
        fun main() {
            displayResult()
        }
    """.trimIndent()
    
    File(randomFileName).writeText(fileContent)
    println("结果已保存到: $randomFileName")
}
