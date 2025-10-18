#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    // 使用当前时间作为随机种子
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 generator(seed);
    std::uniform_int_distribution<int> distribution(100000, 999999); // 生成6位随机数
    
    int random_num = distribution(generator);
    return "swap_data_" + std::to_string(random_num) + extension;
}

// 将两个值保存到随机命名的文件中
template<typename T>
std::string save_to_random_file(const T& a, const T& b, const std::string& extension = ".txt") {
    std::string filename = generate_random_filename(extension);
    
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Value 1: " << a << std::endl;
        file << "Value 2: " << b << std::endl;
        file.close();
        std::cout << "Data saved to file: " << filename << std::endl;
        return filename;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return "";
    }
}

int main() {
    // 示例：使用整数
    std::cout << "=== Integer Swap Example ===" << std::endl;
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    
    // 保存原始值到文件
    save_to_random_file(x, y, "_before.txt");
    
    // 执行交换
    swap_values(x, y);
    
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    
    // 保存交换后的值到文件
    save_to_random_file(x, y, "_after.txt");
    
    // 示例：使用字符串
    std::cout << "\n=== String Swap Example ===" << std::endl;
    std::string str1 = "Hello";
    std::string str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    // 保存原始值到文件
    save_to_random_file(str1, str2, "_before.txt");
    
    // 执行交换
    swap_values(str1, str2);
    
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    // 保存交换后的值到文件
    save_to_random_file(str1, str2, "_after.txt");
    
    // 示例：使用双精度浮点数
    std::cout << "\n=== Double Swap Example ===" << std::endl;
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    
    // 保存原始值到文件
    save_to_random_file(a, b, "_before.txt");
    
    // 执行交换
    swap_values(a, b);
    
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;
    
    // 保存交换后的值到文件
    save_to_random_file(a, b, "_after.txt");
    
    return 0;
}