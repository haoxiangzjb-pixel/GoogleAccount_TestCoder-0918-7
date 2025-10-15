#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    // 使用时间作为基础生成更唯一的名称
    auto now = std::time(nullptr);
    std::string filename = "swap_output_" + std::to_string(now) + "_" + std::to_string(dis(gen)) + extension;
    return filename;
}

// 模板函数：交换两个变量并将结果保存到随机命名的文件中
template<typename T>
std::string swapAndSave(T& a, T& b) {
    // 交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFileName(".txt");
    
    // 将交换后的值保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value a: " << a << "\n";
        file << "Value b: " << b << "\n";
        file.close();
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
    
    return filename;
}

int main() {
    // 测试整数交换
    int intA = 10, intB = 20;
    std::cout << "Before swap (integers): a=" << intA << ", b=" << intB << std::endl;
    std::string intFile = swapAndSave(intA, intB);
    std::cout << "After swap (integers): a=" << intA << ", b=" << intB << std::endl << std::endl;
    
    // 测试浮点数交换
    double doubleA = 15.5, doubleB = 25.8;
    std::cout << "Before swap (doubles): a=" << doubleA << ", b=" << doubleB << std::endl;
    std::string doubleFile = swapAndSave(doubleA, doubleB);
    std::cout << "After swap (doubles): a=" << doubleA << ", b=" << doubleB << std::endl << std::endl;
    
    // 测试字符串交换
    std::string strA = "Hello", strB = "World";
    std::cout << "Before swap (strings): a=" << strA << ", b=" << strB << std::endl;
    std::string strFile = swapAndSave(strA, strB);
    std::cout << "After swap (strings): a=" << strA << ", b=" << strB << std::endl << std::endl;
    
    return 0;
}