import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.random.Random

/**
 * 使用Kotlin协程发起网络请求的示例
 */
class NetworkRequestWithCoroutines {
    
    /**
     * 发起GET请求
     */
    suspend fun makeGetRequest(url: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "Kotlin App")
            
            val response = StringBuilder()
            BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
                var line: String?
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
            }
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    /**
     * 发起POST请求
     */
    suspend fun makePostRequest(url: String, body: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "POST"
            connection.doOutput = true
            connection.setRequestProperty("Content-Type", "application/json")
            connection.setRequestProperty("User-Agent", "Kotlin App")
            
            connection.outputStream.use { outputStream ->
                outputStream.write(body.toByteArray())
            }
            
            val response = StringBuilder()
            BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
                var line: String?
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
            }
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
}

/**
 * 生成随机文件名
 */
fun generateRandomFileName(): String {
    val chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    val randomString = (1..10).map { chars[Random.nextInt(chars.length)] }.joinToString("")
    return "${randomString}.kt"
}

fun main() = runBlocking {
    val networkClient = NetworkRequestWithCoroutines()
    
    // 示例：发起一个GET请求
    println("发起网络请求...")
    val response = async { 
        networkClient.makeGetRequest("https://httpbin.org/get") 
    }
    
    // 等待响应并打印
    val result = response.await()
    println("响应内容: ${result.take(200)}...") // 只打印前200个字符
    
    // 生成随机文件名并保存响应到文件
    val randomFileName = generateRandomFileName()
    val filePath = "/workspace/$randomFileName"
    
    // 保存网络请求代码到随机命名的.kt文件
    val codeContent = """
        // 网络请求结果保存
        // 请求URL: https://httpbin.org/get
        // 响应长度: ${result.length} 字符
        
        import kotlinx.coroutines.*
        
        /**
         * 使用Kotlin协程发起网络请求
         */
        class NetworkRequestWithCoroutines {
            
            suspend fun makeGetRequest(url: String): String = withContext(Dispatchers.IO) {
                try {
                    val connection = java.net.URL(url).openConnection() as java.net.HttpURLConnection
                    connection.requestMethod = "GET"
                    connection.setRequestProperty("User-Agent", "Kotlin App")
                    
                    val response = StringBuilder()
                    java.io.BufferedReader(java.io.InputStreamReader(connection.inputStream)).use { reader ->
                        var line: String?
                        while (reader.readLine().also { line = it } != null) {
                            response.append(line)
                        }
                    }
                    
                    connection.disconnect()
                    response.toString()
                } catch (e: Exception) {
                    "Error: \${e.message}"
                }
            }
        }
    """.trimIndent()
    
    // 写入文件
    java.io.File(filePath).writeText(codeContent)
    println("网络请求代码已保存到: $filePath")
}