import kotlinx.coroutines.*

// 模拟网络请求的函数
suspend fun performNetworkRequest(url: String): String {
    // 使用withContext切换到IO调度器（在实际应用中会执行网络请求）
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 返回模拟的响应
        "模拟响应: $url"
    }
}

// 模拟更复杂的网络请求
suspend fun fetchPost(id: Int): String {
    return withContext(Dispatchers.IO) {
        delay(500) // 模拟网络延迟
        "{ \"id\": $id, \"title\": \"Sample Post $id\", \"body\": \"This is the body of post $id\" }"
    }
}

fun main() = runBlocking {
    println("开始使用Kotlin协程发起网络请求...")
    
    try {
        // 发起单个网络请求
        val response = performNetworkRequest("https://api.example.com/data")
        println("响应: $response")
        
        // 发起另一个网络请求获取帖子信息
        val postResponse = fetchPost(1)
        println("帖子响应: $postResponse")
        
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
        e.printStackTrace()
    }
    
    println("\n并发发起多个网络请求...")
    
    // 并发发起多个请求
    val requests = (1..5).map { id ->
        async { fetchPost(id) }
    }
    
    // 等待所有请求完成
    val results = awaitAll(*requests.toTypedArray())
    results.forEachIndexed { index, result ->
        println("请求 ${index + 1} 结果: $result")
    }
    
    println("所有网络请求完成")
}