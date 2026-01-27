import kotlinx.coroutines.*
import kotlinx.serialization.Serializable
import kotlinx.serialization.json.Json
import java.io.File
import java.util.*

@Serializable
data class ApiResponse(
    val id: Int,
    val title: String,
    val body: String
)

fun main() = runBlocking {
    // 创建协程作用域
    val job = launch(Dispatchers.IO) {
        try {
            // 发起网络请求（这里以JSONPlaceholder为例）
            val url = "https://jsonplaceholder.typicode.com/posts/1"
            val response = HttpRequest(url).get()
            
            if (response.status == 200) {
                // 解析响应
                val json = Json.decodeFromString<ApiResponse>(response.body)
                
                // 生成随机文件名
                val randomFileName = generateRandomFileName()
                
                // 保存到文件
                saveToFile(json, randomFileName)
                
                println("成功获取数据并保存到: $randomFileName")
                println("数据内容: $json")
            } else {
                println("请求失败，状态码: ${response.status}")
            }
        } catch (e: Exception) {
            println("发生错误: ${e.message}")
            e.printStackTrace()
        }
    }
    
    // 等待协程完成
    job.join()
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random(System.currentTimeMillis())
    val chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    val filename = StringBuilder()
    
    repeat(10) {
        filename.append(chars[random.nextInt(chars.length)])
    }
    
    return "${filename.toString()}.kt"
}

// 保存数据到文件
fun saveToFile(data: Any, fileName: String) {
    val file = File(fileName)
    file.writeText(Json.encodeToString(data))
}

// 简单的HTTP请求类（需要添加kotlinx-coroutines-io依赖）
class HttpRequest(private val url: String) {
    suspend fun get(): HttpResponse {
        // 这里需要实现实际的HTTP请求
        // 可以使用OkHttp、Ktor等库
        // 示例中仅作占位
        throw UnsupportedOperationException("请使用OkHttp或Ktor实现HTTP请求")
    }
}

data class HttpResponse(
    val status: Int,
    val body: String
)