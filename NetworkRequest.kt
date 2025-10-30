import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.util.*

// 使用协程发起真实网络请求的Kotlin示例
suspend fun makeNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        try {
            // 发起一个真实的网络请求，使用JSONPlaceholder API
            val url = URL("https://jsonplaceholder.typicode.com/todos/1")
            val connection = url.openConnection()
            connection.setRequestProperty("User-Agent", "Kotlin App")
            val response = connection.getInputStream().bufferedReader().readText()
            response
        } catch (e: Exception) {
            "网络请求失败: ${e.message}"
        }
    }
}

fun generateRandomKotlinFileName(): String {
    val random = Random()
    val fileName = "RandomFile_${random.nextInt(100000)}.kt"
    return fileName
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    // 使用协程发起网络请求
    val result = withTimeout(10000) { // 设置10秒超时
        makeNetworkRequest()
    }
    
    println("网络请求完成，结果:")
    println(result)
    
    // 生成随机文件名
    val randomFileName = generateRandomKotlinFileName()
    println("生成的随机文件名: $randomFileName")
    
    // 将结果保存到随机命名的.kt文件中
    val fileContent = """// 保存的网络请求结果
val networkResponse = \"$result\"

fun main() {
    println("网络响应: $networkResponse")
}
"""
    
    File(randomFileName).writeText(fileContent)
    println("结果已保存到文件: $randomFileName")
}