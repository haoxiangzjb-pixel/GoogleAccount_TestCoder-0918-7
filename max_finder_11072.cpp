#include <iostream>
#include <vector>
#include <algorithm>

int main() {
    std::vector<int> arr = {5, 12, 3, 89, 45, 67, 23, 100, 8, 15};
    
    if (arr.empty()) {
        std::cout << "Массив пуст!" << std::endl;
        return 1;
    }
    
    int max_num = *std::max_element(arr.begin(), arr.end());
    
    std::cout << "Максимальное число в массиве: " << max_num << std::endl;
    
    return 0;
}
