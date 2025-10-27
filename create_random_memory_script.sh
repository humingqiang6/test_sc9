#!/bin/bash

# 创建一个随机命名的.sh文件并写入内存检查脚本

# 生成随机文件名
random_filename="memory_check_$(date +%s)_$$.sh"

# 将内存检查脚本内容写入随机命名的文件
cat > "$random_filename" << 'EOF'
#!/bin/bash

# 检查系统内存使用情况的脚本

echo "系统内存使用情况报告"
echo "生成时间: $(date)"
echo "----------------------------------------"

# 显示总内存、已用内存、可用内存
echo "内存总量: $(free -h | awk 'NR==2{print $2}')"
echo "已用内存: $(free -h | awk 'NR==2{print $3}')"
echo "可用内存: $(free -h | awk 'NR==2{print $4}')"
echo "内存使用率: $(free | awk 'NR==2{printf("%.2f%%", $3*100/$2)}')"
echo "----------------------------------------"

# 显示内存使用详情
echo "详细内存信息:"
free -h

echo "----------------------------------------"
# 显示内存使用最高的前10个进程
echo "内存使用最高的前10个进程:"
ps aux --sort=-%mem | head -11
EOF

# 给新创建的脚本添加执行权限
chmod +x "$random_filename"

echo "已创建内存检查脚本: $random_filename"
echo "脚本已设置为可执行"