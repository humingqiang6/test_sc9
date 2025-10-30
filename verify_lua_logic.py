import random
import os
from datetime import datetime

# 模拟Lua脚本的逻辑

# 创建一个字典来存储学生成绩（类似Lua表）
student_grades = {
    "Alice": 85,
    "Bob": 92,
    "Charlie": 78,
    "Diana": 96,
    "Eve": 88
}

# 计算平均分
total = sum(student_grades.values())
count = len(student_grades)
average = total / count

# 打印结果
print("学生成绩:")
for name, grade in student_grades.items():
    print(f"{name}: {grade}")

print(f"\n平均分: {average:.2f}")

# 生成随机文件名（类似Lua脚本）
random.seed()
random_name = f"grades_output_{random.randint(100000, 999999)}.lua"

# 将数据写入Lua格式的文件
with open(random_name, 'w') as file:
    file.write("-- 学生成绩数据\n")
    file.write("local student_grades = {\n")
    for name, grade in student_grades.items():
        file.write(f'    ["{name}"] = {grade},\n')
    file.write("}\n\n")
    file.write("-- 平均分\n")
    file.write(f"local average = {average:.2f}\n\n")
    file.write("return {grades = student_grades, average = average}\n")

print(f"\n数据已保存到文件: {random_name}")

# 验证生成的文件
print("\n生成的文件内容:")
with open(random_name, 'r') as file:
    print(file.read())