#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

// Функция для генерации случайного имени файла
std::string generateRandomFileName() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    std::string fileName = "output_";
    for (int i = 0; i < 8; ++i) { // Добавляем 8 случайных символов
        fileName += charset[dis(gen)];
    }
    fileName += ".txt"; // Добавляем расширение .txt
    
    return fileName;
}

int main() {
    // Определяем массив чисел
    std::vector<int> numbers = {3, 7, 2, 9, 1, 8, 4, 6, 5};
    
    // Проверяем, что массив не пустой
    if (numbers.empty()) {
        std::cerr << "Массив пуст!" << std::endl;
        return 1;
    }
    
    // Находим максимальное значение в массиве
    int maxElement = *std::max_element(numbers.begin(), numbers.end());
    
    // Генерируем случайное имя файла
    std::string fileName = generateRandomFileName();
    
    // Открываем файл для записи
    std::ofstream outFile(fileName);
    
    // Проверяем, открыт ли файл
    if (!outFile.is_open()) {
        std::cerr << "Не удалось открыть файл для записи!" << std::endl;
        return 1;
    }
    
    // Записываем максимальное значение в файл
    outFile << maxElement << std::endl;
    
    // Закрываем файл
    outFile.close();
    
    // Выводим информацию о результате
    std::cout << "Максимальное значение в массиве: " << maxElement << std::endl;
    std::cout << "Результат сохранен в файл: " << fileName << std::endl;
    
    return 0;
}