import kotlinx.coroutines.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    println("发起网络请求...")
    delay(2000) // 模拟网络延迟
    return """{
        "status": "success",
        "message": "Hello from network request!",
        "timestamp": "${System.currentTimeMillis()}",
        "data": {
            "id": 123,
            "name": "Sample Data"
        }
    }"""
}

// 保存数据到随机命名的.kt文件
fun saveToRandomKtFile(content: String): String {
    val randomFileName = "GeneratedFile_${System.currentTimeMillis()}_${(1000..9999).random()}.kt"
    val file = java.io.File(randomFileName)
    
    file.writeText("""
        // Generated file: $randomFileName
        // Timestamp: ${java.util.Date()}
        
        package generated
        
        object NetworkData {
            const val DATA = ${content.replace("\n", "\\n")}
        }
    """.trimIndent())
    
    println("数据已保存到: $randomFileName")
    return randomFileName
}

println("开始协程网络请求示例...")

// 使用协程运行网络请求
runBlocking {
    try {
        val result = fetchNetworkData()
        println("网络请求完成!")
        println("响应数据: $result")
        
        // 保存到随机命名的.kt文件
        val fileName = saveToRandomKtFile(result)
        println("结果已保存到文件: $fileName")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}

println("程序执行完成!")