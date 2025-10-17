import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.io.println

/**
 * 使用Kotlin协程发起网络请求的示例
 */
class NetworkRequestCoroutine {
    
    /**
     * 使用协程发起GET请求
     */
    suspend fun makeNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "Kotlin-Coroutine-Client/1.0")
            
            val responseCode = connection.responseCode
            println("Response Code: $responseCode")
            
            val response = if (responseCode == HttpURLConnection.HTTP_OK) {
                val reader = BufferedReader(InputStreamReader(connection.inputStream))
                reader.use { it.readText() }
            } else {
                "Error: HTTP $responseCode"
            }
            
            connection.disconnect()
            response
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    /**
     * 执行网络请求的主函数
     */
    suspend fun executeRequest() {
        println("Starting network request...")
        
        // 示例请求 - 获取HTTPBIN响应
        val result = makeNetworkRequest("https://httpbin.org/get")
        
        println("Request completed!")
        println("Response: $result")
    }
    
    companion object {
        @JvmStatic
        fun main(args: Array<String>) = runBlocking {
            val networkRequest = NetworkRequestCoroutine()
            networkRequest.executeRequest()
        }
    }
}

// 添加依赖配置注释
/*
在使用此代码前，请确保在build.gradle.kts中添加以下依赖：

dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.7.3")
}

同时在gradle.properties中设置：
kotlin.coroutines=enable
*/