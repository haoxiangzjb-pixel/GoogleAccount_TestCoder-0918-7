import java.io.File
import java.util.*

// 模拟网络请求响应
fun simulateNetworkRequest(): String {
    val jsonResponse = """{
    "slideshow": {
        "author": "Yours Truly",
        "date": "date of publication",
        "slides": [
            {
                "title": "Wake up to WonderWidgets!",
                "type": "all"
            },
            {
                "items": [
                    "Why <em>WonderWidgets</em> are great",
                    "Who <em>buys</em> WonderWidgets"
                ],
                "title": "Overview",
                "type": "all"
            }
        ],
        "title": "Sample Slide Show"
    }
}"""
    return jsonResponse
}

fun saveToFile(content: String): String {
    // 生成随机文件名
    val randomFileName = "NetworkResponse_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    
    file.writeText(content)
    println("Data saved to file: $randomFileName")
    
    return randomFileName
}

fun main() {
    println("模拟发起网络请求...")
    
    // 模拟网络请求
    val data = simulateNetworkRequest()
    
    println("收到响应: ${data.take(100)}...") // 只打印前100个字符
    
    val fileName = saveToFile(data)
    
    println("完成！数据已保存到 $fileName")
}