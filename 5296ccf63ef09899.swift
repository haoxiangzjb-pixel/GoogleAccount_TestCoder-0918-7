//
//  5296ccf63ef09899.swift
//  String Extension for Reverse Method
//

import Foundation

extension String {
    /// Reverses the string and returns a new string
    func reversed() -> String {
        return String(self.reversed())
    }
}

// Example usage:
// let originalString = "Hello, World!"
// let reversedString = originalString.reversed()
// print(reversedString) // Output: "!dlroW ,olleH"