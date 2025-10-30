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
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 模板函数：交换两个变量并将结果保存到随机命名的文件中
template<typename T>
void swapAndSave(T& a, T& b, const std::string& description = "") {
    std::cout << "交换前: a = " << a << ", b = " << b << std::endl;
    
    // 执行交换
    swap(a, b);
    
    std::cout << "交换后: a = " << a << ", b = " << b << std::endl;
    
    // 生成随机文件名
    std::string filename = generateRandomFileName(".txt");
    
    // 将结果写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "变量交换结果\n";
        if (!description.empty()) {
            file << "描述: " << description << "\n";
        }
        file << "交换后的值:\n";
        file << "a = " << a << "\n";
        file << "b = " << b << "\n";
        file.close();
        std::cout << "结果已保存到文件: " << filename << std::endl;
    } else {
        std::cerr << "无法创建文件: " << filename << std::endl;
    }
}

int main() {
    // 测试整数
    int int_a = 10, int_b = 20;
    std::cout << "=== 整数交换测试 ===" << std::endl;
    swapAndSave(int_a, int_b, "整数交换测试");
    
    std::cout << std::endl;
    
    // 测试浮点数
    double double_a = 3.14, double_b = 2.71;
    std::cout << "=== 浮点数交换测试 ===" << std::endl;
    swapAndSave(double_a, double_b, "浮点数交换测试");
    
    std::cout << std::endl;
    
    // 测试字符串
    std::string str_a = "Hello", str_b = "World";
    std::cout << "=== 字符串交换测试 ===" << std::endl;
    swapAndSave(str_a, str_b, "字符串交换测试");
    
    return 0;
}