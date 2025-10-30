# Kotlin协程网络请求示例

此项目演示了如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中。

## 代码说明

`simple_network_request.kt` 文件包含：

1. 使用 `kotlinx.coroutines` 库的协程
2. 模拟网络请求的函数
3. 生成随机文件名的函数
4. 将网络请求结果保存到随机命名的.kt文件的逻辑

## 代码示例

```kotlin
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
```

## 构建文件

`build.gradle.kts` 包含协程库的依赖：

```kotlin
plugins {
    kotlin("jvm") version "2.2.21"
    application
}

repositories {
    mavenCentral()
}

dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.10.1")
}

application {
    mainClass.set("SimpleNetworkRequestKt")
}
```

## 运行说明

在具有完整Kotlin环境的系统上，可以通过以下命令运行：

```bash
gradle run
```

这将执行网络请求，生成随机命名的.kt文件，并将结果保存其中。