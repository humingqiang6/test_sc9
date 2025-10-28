#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名的辅助函数
std::string generateRandomFilename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "random_file_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwappedValuesToFile(T& a, T& b, const std::string& valueNameA = "Value A", const std::string& valueNameB = "Value B") {
    // 交换值
    swap(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 将交换后的值写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << valueNameA << ": " << a << std::endl;
        file << valueNameB << ": " << b << std::endl;
        file.close();
        std::cout << "交换后的值已保存到文件: " << filename << std::endl;
    } else {
        std::cerr << "无法创建文件: " << filename << std::endl;
    }
}

// 重载版本：不交换值，仅保存当前值到随机文件
template<typename T>
void saveCurrentValuesToFile(T& a, T& b, const std::string& valueNameA = "Value A", const std::string& valueNameB = "Value B") {
    std::string filename = generateRandomFilename(".txt");
    
    std::ofstream file(filename);
    if (file.is_open()) {
        file << valueNameA << ": " << a << std::endl;
        file << valueNameB << ": " << b << std::endl;
        file.close();
        std::cout << "当前值已保存到文件: " << filename << std::endl;
    } else {
        std::cerr << "无法创建文件: " << filename << std::endl;
    }
}

int main() {
    // 示例1: 整数交换
    int x = 10, y = 20;
    std::cout << "交换前 - x: " << x << ", y: " << y << std::endl;
    saveSwappedValuesToFile(x, y, "x", "y");
    std::cout << "交换后 - x: " << x << ", y: " << y << std::endl << std::endl;
    
    // 示例2: 浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "交换前 - a: " << a << ", b: " << b << std::endl;
    saveSwappedValuesToFile(a, b, "a", "b");
    std::cout << "交换后 - a: " << a << ", b: " << b << std::endl << std::endl;
    
    // 示例3: 字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "交换前 - str1: " << str1 << ", str2: " << str2 << std::endl;
    saveSwappedValuesToFile(str1, str2, "str1", "str2");
    std::cout << "交换后 - str1: " << str1 << ", str2: " << str2 << std::endl << std::endl;
    
    // 示例4: 仅保存当前值而不交换
    int p = 100, q = 200;
    std::cout << "仅保存不交换 - p: " << p << ", q: " << q << std::endl;
    saveCurrentValuesToFile(p, q, "p", "q");
    std::cout << "值未交换 - p: " << p << ", q: " << q << std::endl;
    
    return 0;
}
