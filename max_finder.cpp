#include <iostream>
#include <vector>
#include <algorithm>
#include <fstream>
#include <string>
#include <cstdlib>
#include <ctime>

int main() {
    // Пример массива
    std::vector<int> arr = {3, 7, 2, 9, 1, 8, 4};
    
    // Находим максимальное значение
    int max_val = *std::max_element(arr.begin(), arr.end());
    
    std::cout << "Максимальное значение в массиве: " << max_val << std::endl;
    
    // Генерируем случайное имя файла
    std::string filename = "result_";
    srand(time(0));
    for(int i = 0; i < 6; i++) {
        filename += 'a' + (rand() % 26);
    }
    filename += ".txt";
    
    // Сохраняем результат в файл
    std::ofstream file(filename);
    if(file.is_open()) {
        file << "Максимальное значение в массиве: " << max_val << std::endl;
        file.close();
        std::cout << "Результат сохранен в файл: " << filename << std::endl;
    } else {
        std::cerr << "Не удалось создать файл: " << filename << std::endl;
        return 1;
    }
    
    return 0;
}