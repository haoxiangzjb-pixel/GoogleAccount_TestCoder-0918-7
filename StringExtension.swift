// StringExtension.swift
// This file contains an extension for the String type to add a reverse method.

extension String {
    /// Reverses the characters in the string and returns a new string.
    /// - Returns: A new string with the characters in reverse order.
    func reversed() -> String {
        return String(self.reversed())
    }
}

// Example usage:
// let originalString = "Hello, world!"
// let reversedString = originalString.reversed()
// print(reversedString) // Output: !dlrow ,olleH