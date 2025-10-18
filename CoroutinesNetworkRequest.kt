import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.system.exitProcess

fun main() = runBlocking {
    println("使用Kotlin协程发起网络请求...")
    
    try {
        // 使用协程发起网络请求
        val response = withContext(Dispatchers.IO) {
            makeHttpRequest("https://httpbin.org/get")
        }
        
        println("响应内容:")
        println(response)
        
        // 生成随机文件名并保存响应内容
        val randomFileName = "coroutine_response_${System.currentTimeMillis()}_${(1000..9999).random()}.kt"
        saveToFile(randomFileName, response)
        
        println("响应内容已保存到文件: $randomFileName")
    } catch (e: Exception) {
        println("请求失败: ${e.message}")
        exitProcess(1)
    }
}

suspend fun makeHttpRequest(urlString: String): String = withContext(Dispatchers.IO) {
    val url = URL(urlString)
    val connection = url.openConnection() as HttpURLConnection
    connection.requestMethod = "GET"
    connection.setRequestProperty("User-Agent", "Kotlin-Coroutine-Example")
    connection.connectTimeout = 5000
    connection.readTimeout = 5000
    
    val responseCode = connection.responseCode
    if (responseCode == HttpURLConnection.HTTP_OK) {
        val reader = BufferedReader(InputStreamReader(connection.inputStream))
        val response = reader.readText()
        reader.close()
        response
    } else {
        throw Exception("HTTP请求失败，状态码: $responseCode")
    }
}

fun saveToFile(fileName: String, content: String) {
    val file = java.io.File(fileName)
    file.writeText(content)
    println("文件已保存到: ${file.absolutePath}")
}