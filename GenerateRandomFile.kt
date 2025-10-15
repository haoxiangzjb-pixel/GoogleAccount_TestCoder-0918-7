import kotlin.random.Random

/**
 * 生成随机文件名
 */
fun generateRandomFileName(): String {
    val chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    val randomString = (1..10).map { chars[Random.nextInt(chars.length)] }.joinToString("")
    return "${randomString}.kt"
}

fun main() {
    println("生成随机命名的Kotlin文件...")
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    val filePath = "/workspace/$randomFileName"
    
    // 创建包含网络请求代码的文件内容
    val codeContent = """
        /**
         * 使用Kotlin协程发起网络请求
         * 
         * 示例代码展示如何使用Kotlin协程进行网络请求
         */
        import kotlinx.coroutines.*
        import java.io.BufferedReader
        import java.io.InputStreamReader
        import java.net.HttpURLConnection
        import java.net.URL
        
        class NetworkRequestWithCoroutines {
            
            /**
             * 使用协程发起GET请求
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
                    "Error: \${e.message}"
                }
            }
            
            /**
             * 使用协程发起POST请求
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
                    "Error: \${e.message}"
                }
            }
        }
        
        /**
         * 示例使用协程发起网络请求
         */
        fun exampleUsage() = runBlocking {
            val networkClient = NetworkRequestWithCoroutines()
            
            // GET请求示例
            val getResult = async { 
                networkClient.makeGetRequest("https://httpbin.org/get") 
            }
            
            // POST请求示例
            val postData = "{\\"key\\": \\"value\\"}"
            val postResult = async { 
                networkClient.makePostRequest("https://httpbin.org/post", postData) 
            }
            
            println("GET Response: \${getResult.await().take(100)}...")
            println("POST Response: \${postResult.await().take(100)}...")
        }
    """.trimIndent()
    
    // 写入文件
    java.io.File(filePath).writeText(codeContent)
    println("网络请求代码已保存到: $filePath")
    
    println("成功创建随机命名的Kotlin文件: $randomFileName")
}