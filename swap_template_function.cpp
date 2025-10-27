#include <iostream>
#include <utility> // for std::swap
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数：交换两个变量的值
template<typename T>
void mySwap(T& a, T& b) {
    T temp = std::move(a);
    a = std::move(b);
    b = std::move(temp);
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".cpp") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999);
    
    std::string filename = "random_" + std::to_string(dis(gen)) + extension;
    return filename;
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    mySwap(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;

    // 示例：交换字符串
    std::string str1 = "Hello";
    std::string str2 = "World";
    std::cout << "交换前: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    mySwap(str1, str2);
    std::cout << "交换后: str1 = " << str1 << ", str2 = " << str2 << std::endl;

    // 将模板函数代码保存到随机命名的文件中
    std::string randomFileName = generateRandomFileName(".cpp");
    std::ofstream file(randomFileName);
    
    if (file.is_open()) {
        file << "#include <iostream>\n";
        file << "#include <utility> // for std::swap\n\n";
        file << "// 模板函数：交换两个变量的值\n";
        file << "template<typename T>\n";
        file << "void mySwap(T& a, T& b) {\n";
        file << "    T temp = std::move(a);\n";
        file << "    a = std::move(b);\n";
        file << "    b = std::move(temp);\n";
        file << "}\n\n";
        file << "int main() {\n";
        file << "    // 示例：交换整数\n";
        file << "    int x = 10, y = 20;\n";
        file << "    std::cout << \"交换前: x = \" << x << \", y = \" << y << std::endl;\n";
        file << "    mySwap(x, y);\n";
        file << "    std::cout << \"交换后: x = \" << x << \", y = \" << y << std::endl;\n\n";
        file << "    return 0;\n";
        file << "}\n";
        
        file.close();
        std::cout << "模板函数代码已保存到文件: " << randomFileName << std::endl;
    } else {
        std::cout << "无法创建文件!" << std::endl;
    }

    return 0;
}