import java.io.File
import java.util.*

fun main() {
    try {
        println("模拟发起网络请求...")
        
        // Simulate a network response (in a real scenario, this would come from an actual HTTP request)
        val responseBody = """{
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
        
        println("请求成功，响应长度: ${responseBody.length} 字符")
        
        // Generate random filename with .kt extension
        val randomFileName = "Response_${UUID.randomUUID()}.kt"
        val file = File(randomFileName)
        
        // Write the response to the randomly named .kt file
        file.writeText("// 网络请求响应内容\nval responseContent = \"\"\"\n$responseBody\n\"\"\"")
        
        println("响应内容已保存到文件: $randomFileName")
        println("文件大小: ${file.length()} 字节")
        
        // Show the content of the created file
        println("\n文件内容预览:")
        val content = file.readText()
        println(content.take(200) + if (content.length > 200) "..." else "")
        
        // List all .kt files in the current directory to confirm creation
        println("\n当前目录中的 .kt 文件:")
        File(".").listFiles { _, name -> name.endsWith(".kt") }?.forEach { 
            println("- ${it.name} (${it.length()} 字节)")
        }
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}