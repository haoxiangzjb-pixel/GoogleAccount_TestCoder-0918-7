#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <fstream>

int main() {
    // Create a sample array
    std::vector<int> arr = {3, 7, 2, 9, 1, 8, 5};
    
    // Find the maximum element
    int max_element = *std::max_element(arr.begin(), arr.end());
    
    std::cout << "Maximum element in the array: " << max_element << std::endl;
    
    // Generate a random filename
    std::string filename = "max_result_" + std::to_string(std::rand() % 10000) + ".txt";
    
    // Write the result to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Maximum element in the array: " << max_element << std::endl;
        file.close();
        std::cout << "Result saved to file: " << filename << std::endl;
    } else {
        std::cout << "Could not open file for writing." << std::endl;
    }
    
    return 0;
}