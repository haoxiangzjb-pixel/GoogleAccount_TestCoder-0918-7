import kotlin.random.Random
import kotlinx.coroutines.*

/**
 * 生成随机文件名
 */
fun generateRandomFileName(): String {
    val chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    val randomString = (1..10).map { chars[Random.nextInt(chars.length)] }.joinToString("")
    return "${randomString}.kt"
}

fun main() = runBlocking {
    println("创建网络请求示例代码...")
    
    // 模拟网络请求结果
    val simulatedResponse = """
        {
            "url": "https://httpbin.org/get",
            "status": 200,
            "headers": {
                "User-Agent": "Kotlin App",
                "Accept": "*/*"
            },
            "data": "Sample response data from server"
        }
    """.trimIndent()
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    val filePath = "/workspace/$randomFileName"
    
    // 创建包含网络请求代码的文件内容
    val codeContent = """
        /**
         * Kotlin协程网络请求示例代码
         * 生成时间: ${java.time.LocalDateTime.now()}
         * 
         * 这是一个使用Kotlin协程进行网络请求的示例。
         * 使用了 kotlinx.coroutines 库来处理异步操作。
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
                    "Error: ${'$'}{e.message}"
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
                    "Error: ${'$'}{e.message}"
                }
            }
        }
        
        // 示例使用
        fun main() = runBlocking {
            val networkClient = NetworkRequestWithCoroutines()
            
            // GET请求示例
            val getResult = async { 
                networkClient.makeGetRequest("https://httpbin.org/get") 
            }
            
            // POST请求示例
            val postData = "{${'"'}key${'"'}: ${'"'}value${'"'}}"
            val postResult = async { 
                networkClient.makePostRequest("https://httpbin.org/post", postData) 
            }
            
            println("GET Response: ${'$'}{getResult.await().take(100)}...")
            println("POST Response: ${'$'}{postResult.await().take(100)}...")
        }
    """.trimIndent()
    
    // 写入文件
    java.io.File(filePath).writeText(codeContent)
    println("网络请求代码已保存到: $filePath")
    
    // 也保存模拟的响应数据到另一个随机命名的文件
    val dataFileName = generateRandomFileName()
    val dataFilePath = "/workspace/$dataFileName"
    
    val dataContent = """
        // 模拟网络请求响应数据
        // 请求时间: ${java.time.LocalDateTime.now()}
        
        val simulatedResponse = ${"`"}${"`"}${"`"}
        $simulatedResponse
        ${"`"}${"`"}${"`"}
        
        fun main() {
            println("模拟响应数据:")
            println(simulatedResponse)
        }
    """.trimIndent()
    
    java.io.File(dataFilePath).writeText(dataContent)
    println("模拟响应数据已保存到: $dataFilePath")
    
    println("完成！已创建两个随机命名的.kt文件:")
    println("1. $filePath")
    println("2. $dataFilePath")
}