# Nim宏示例：生成重复代码

macro repeatCode(count: static[int], body: untyped): untyped =
  ## 该宏将给定的代码块重复指定次数
  result = newStmtList()
  for i in 0..<count:
    result.add(body)

# 使用示例
when isMainModule:
  echo "开始执行重复代码宏..."
  
  # 重复打印语句5次
  repeatCode(5):
    echo "这是重复的代码行"
  
  # 重复计算并打印
  var sum = 0
  repeatCode(3):
    sum += 1
    echo "当前累加值: ", sum
  
  echo "宏执行完成!"
