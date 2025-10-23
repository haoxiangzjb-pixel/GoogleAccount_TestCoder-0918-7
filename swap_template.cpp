#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    auto now = std::chrono::high_resolution_clock::now();
    auto duration = now.time_since_epoch();
    auto seed = std::chrono::duration_cast<std::chrono::nanoseconds>(duration).count();
    
    std::mt19937_64 gen(seed);
    std::uniform_int_distribution<long long> dis(100000000000000LL, 999999999999999LL);
    
    long long random_num = dis(gen);
    return "swap_result_" + std::to_string(random_num) + extension;
}

// 将交换后的值保存到文件
template<typename T>
void saveSwapResult(T& a, T& b, const std::string& filename) {
    // 交换值
    swap(a, b);
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value a: " << a << "\n";
        file << "Value b: " << b << "\n";
        file.close();
        std::cout << "Swap result saved to: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 示例用法
int main() {
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    
    std::string filename = generateRandomFileName(".txt");
    saveSwapResult(x, y, filename);
    
    std::cout << "After function call: x = " << x << ", y = " << y << std::endl;
    
    // 测试不同类型的变量
    double a = 3.14, b = 2.71;
    std::cout << "\nBefore swap: a = " << a << ", b = " << b << std::endl;
    
    std::string filename2 = generateRandomFileName(".txt");
    saveSwapResult(a, b, filename2);
    
    std::cout << "After function call: a = " << a << ", b = " << b << std::endl;
    
    // 测试字符串类型
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\nBefore swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    std::string filename3 = generateRandomFileName(".txt");
    saveSwapResult(str1, str2, filename3);
    
    std::cout << "After function call: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}