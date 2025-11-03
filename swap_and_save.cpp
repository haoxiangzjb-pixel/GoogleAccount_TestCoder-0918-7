#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    std::ostringstream oss;
    oss << "random_file_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_swapped_values(T& a, T& b, const std::string& prefix = "") {
    // 先交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    if (!prefix.empty()) {
        filename = prefix + "_" + filename;
    }
    
    // 将交换后的值保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value a: " << a << "\n";
        file << "Value b: " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 重载版本：不修改原值，仅保存到文件
template<typename T>
void save_values_to_random_file(const T& a, const T& b, const std::string& prefix = "") {
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    if (!prefix.empty()) {
        filename = prefix + "_" + filename;
    }
    
    // 将值保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Original values:\n";
        file << "Value a: " << a << "\n";
        file << "Value b: " << b << "\n";
        
        // 然后交换并保存
        T temp_a = a;
        T temp_b = b;
        swap_values(temp_a, temp_b);
        
        file << "\nAfter swap:\n";
        file << "Value a: " << temp_a << "\n";
        file << "Value b: " << temp_b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 主函数 - 演示用法
int main() {
    // 测试整数
    int a = 10, b = 20;
    std::cout << "Original values: a = " << a << ", b = " << b << std::endl;
    save_swapped_values(a, b, "integers");
    std::cout << "After function call: a = " << a << ", b = " << b << std::endl;
    
    std::cout << std::endl;
    
    // 测试浮点数
    double x = 3.14, y = 2.71;
    std::cout << "Original values: x = " << x << ", y = " << y << std::endl;
    save_values_to_random_file(x, y, "floats");
    std::cout << "Original values still: x = " << x << ", y = " << y << std::endl;
    
    std::cout << std::endl;
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Original values: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    save_swapped_values(str1, str2, "strings");
    std::cout << "After function call: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}