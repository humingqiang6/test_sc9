// 使用Kotlin协程发起网络请求并保存到随机命名的.kt文件

import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.util.*

// 使用Java内置功能发起网络请求
suspend fun makeNetworkRequest(): String = withContext(Dispatchers.IO) {
    try {
        // 发起HTTP请求到一个公开API
        val url = URL("https://httpbin.org/json")
        val connection = url.openConnection()
        connection.connectTimeout = 5000 // 5秒连接超时
        connection.readTimeout = 5000    // 5秒读取超时
        
        // 读取响应
        val response = connection.getInputStream().bufferedReader().use { it.readText() }
        response
    } catch (e: Exception) {
        // 如果网络请求失败，返回错误信息
        """{"error": "${e.message}", "timestamp": "${System.currentTimeMillis()}"}"""
    }
}

// 保存数据到随机命名的.kt文件
fun saveDataToRandomFile(content: String) {
    // 生成随机文件名
    val timestamp = System.currentTimeMillis()
    val randomNum = (1000..9999).random()
    val fileName = "NetworkResponse_${timestamp}_${randomNum}.kt"
    
    // 创建并写入文件
    val file = File(fileName)
    file.writeText(content)
    
    println("数据已保存到: $fileName")
    println("文件内容预览:\n$content")
}

// 主函数
fun main() = runBlocking {
    println("开始执行网络请求协程示例...")
    
    try {
        // 使用协程发起网络请求
        val response = withTimeout(10000) { // 设置10秒总超时
            makeNetworkRequest()
        }
        
        // 准备要保存的内容 - 创建一个包含响应数据的Kotlin对象
        val fileContent = """
            // 网络请求结果 - 生成时间: ${Date()}
            object NetworkResponse {
                const val DATA = "${response.replace("\"", "\\\"").replace("\n", "\\n")}"
                
                // 响应时间戳
                const val TIMESTAMP = ${System.currentTimeMillis()}
                
                // 请求ID
                const val REQUEST_ID = "${UUID.randomUUID()}"
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        saveDataToRandomFile(fileContent)
        
        println("\n协程网络请求完成！")
        println("随机命名的文件已创建并保存了网络请求结果。")
        
    } catch (e: TimeoutCancellationException) {
        println("请求超时: ${e.message}")
        
        // 即使超时也保存错误信息
        val errorContent = """
            // 网络请求结果 - 生成时间: ${Date()}
            object NetworkResponse {
                const val ERROR = "Request timeout: ${e.message.replace("\"", "\\\"")}"
                const val TIMESTAMP = ${System.currentTimeMillis()}
                const val REQUEST_ID = "${UUID.randomUUID()}"
            }
        """.trimIndent()
        
        saveDataToRandomFile(errorContent)
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        
        // 保存错误信息到文件
        val errorContent = """
            // 网络请求结果 - 生成时间: ${Date()}
            object NetworkResponse {
                const val ERROR = "Error occurred: ${e.message.replace("\"", "\\\"")}"
                const val TIMESTAMP = ${System.currentTimeMillis()}
                const val REQUEST_ID = "${UUID.randomUUID()}"
            }
        """.trimIndent()
        
        saveDataToRandomFile(errorContent)
    }
}