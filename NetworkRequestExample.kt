import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求函数
suspend fun fetchData(): String {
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
    println("Data saved to: $randomFileName")
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    try {
        val result = withTimeout(5000) { // 5秒超时
            fetchData()
        }
        
        // 创建包含结果的Kotlin代码
        val ktContent = """
            // Generated at ${Date()}
            object NetworkResult {
                const val RESPONSE = ${result.replace("\n", "\\n")}
            }
        """.trimIndent()
        
        saveToRandomKtFile(ktContent)
        println("请求完成并已保存到文件")
    } catch (e: TimeoutCancellationException) {
        println("请求超时: ${e.message}")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}