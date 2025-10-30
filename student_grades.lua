-- 创建一个表来存储学生成绩
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- 计算平均分
local total = 0
local count = 0
for name, grade in pairs(student_grades) do
    total = total + grade
    count = count + 1
end

local average = total / count

-- 打印结果
print("学生成绩:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\n平均分: " .. string.format("%.2f", average))

-- 将表和平均分保存到另一个Lua文件
math.randomseed(os.time())

-- 生成随机文件名
local random_name = "grades_output_" .. math.random(100000, 999999) .. ".lua"

-- 写入Lua文件
local file = io.open(random_name, "w")
if file then
    file:write("-- 学生成绩数据\n")
    file:write("local student_grades = {\n")
    for name, grade in pairs(student_grades) do
        file:write('    ["' .. name .. '"] = ' .. grade .. ',\n')
    end
    file:write("}\n\n")
    file:write("-- 平均分\n")
    file:write("local average = " .. string.format("%.2f", average) .. "\n\n")
    file:write("return {grades = student_grades, average = average}\n")
    file:close()
    
    print("\n数据已保存到文件: " .. random_name)
else
    print("无法创建文件: " .. random_name)
end