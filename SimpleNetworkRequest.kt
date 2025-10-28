import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 简单的网络请求模拟函数
suspend fun fetchData(): String {
    println("正在发起网络请求...")
    delay(1000) // 模拟网络延迟
    return """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "id": "${UUID.randomUUID()}"
            }
        }
    """.trimIndent()
}

// 保存数据到随机命名的.kt文件
fun saveToRandomKtFile(content: String) {
    val randomFileName = "Output_${System.currentTimeMillis()}_${(1000..9999).random()}.kt"
    val file = File(randomFileName)
    
    file.writeText(content)
    println("数据已保存到: $randomFileName")
    println("文件内容:\n$content")
}

fun main() = runBlocking {
    println("开始执行协程网络请求示例...")
    
    try {
        val result = withTimeout(5000) { // 5秒超时
            fetchData()
        }
        
        // 创建包含结果的Kotlin代码
        val ktContent = """
            // 生成时间: ${Date()}
            object NetworkResult {
                const val RESPONSE = "${result.replace("\"", "\\\"").replace("\n", "\\n")}"
            }
        """.trimIndent()
        
        saveToRandomKtFile(ktContent)
        println("\n请求完成并已保存到文件")
    } catch (e: TimeoutCancellationException) {
        println("请求超时: ${e.message}")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}