import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    return withContext(Dispatchers.IO) {
        delay(1000) // 模拟网络延迟
        "模拟网络请求响应数据"
    }
}

// 保存内容到随机命名的.kt文件
fun saveToRandomKtFile(content: String): String {
    val randomFileName = "GeneratedFile_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    file.writeText(content)
    println("文件已保存为: $randomFileName")
    return randomFileName
}

// 主函数
fun main() = runBlocking {
    println("开始发起网络请求...")
    
    try {
        // 使用协程发起网络请求
        val result = withTimeout(5000) { // 设置5秒超时
            fetchNetworkData()
        }
        
        println("网络请求成功，收到数据: $result")
        
        // 创建要保存的文件内容
        val fileContent = """// 自动生成的Kotlin文件
// 生成时间: ${Date()}
// 数据来源: 网络请求

val networkData = "$result"

fun processData(): String {
    return networkData.uppercase()
}

fun main() {
    println("处理后的数据: \${processData()}")
}
"""
        
        // 保存到随机命名的.kt文件
        val fileName = saveToRandomKtFile(fileContent)
        println("成功创建文件: $fileName")
        
    } catch (e: TimeoutCancellationException) {
        println("网络请求超时: ${e.message}")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}