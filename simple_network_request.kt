import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的Kotlin协程示例
suspend fun makeNetworkRequest(): String {
    println("正在发起网络请求...")
    delay(2000) // 模拟网络延迟
    return """{
    "userId": 1,
    "id": 1,
    "title": "delectus aut autem",
    "completed": false
}"""
}

fun generateRandomKotlinFileName(): String {
    val random = Random()
    val fileName = "RandomFile_${random.nextInt(1000000)}.kt"
    return fileName
}

fun main() = runBlocking {
    // 使用协程发起网络请求
    val result = withTimeout(5000) { // 设置5秒超时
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
    
    // 验证文件是否创建成功
    val createdFile = File(randomFileName)
    if (createdFile.exists()) {
        println("文件创建成功！文件大小: ${createdFile.length()} 字节")
    } else {
        println("文件创建失败！")
    }
}