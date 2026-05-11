#include <iostream>
#include <algorithm>
#include <vector>

int main() {
    std::vector<int> arr = {3, 15, 7, 92, 4, 56, 21, 8};
    
    if (arr.empty()) {
        std::cout << "Массив пуст." << std::endl;
        return 0;
    }

    int max_val = *std::max_element(arr.begin(), arr.end());

    std::cout << "Максимальное число в массиве: " << max_val << std::endl;

    return 0;
}
