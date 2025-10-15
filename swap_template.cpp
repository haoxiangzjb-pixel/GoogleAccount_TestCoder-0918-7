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
void save_swapped_values_to_file(T& a, T& b, const std::string& prefix = "") {
    // 先交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    if (!prefix.empty()) {
        filename = prefix + "_" + filename;
    }
    
    // 将交换后的值写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

int main() {
    // 示例：使用整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    save_swapped_values_to_file(x, y, "integers");
    std::cout << "After swap in main - x: " << x << ", y: " << y << std::endl;
    
    std::cout << std::endl;
    
    // 示例：使用浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap - a: " << a << ", b: " << b << std::endl;
    save_swapped_values_to_file(a, b, "doubles");
    std::cout << "After swap in main - a: " << a << ", b: " << b << std::endl;
    
    std::cout << std::endl;
    
    // 示例：使用字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    save_swapped_values_to_file(str1, str2, "strings");
    std::cout << "After swap in main - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    return 0;
}