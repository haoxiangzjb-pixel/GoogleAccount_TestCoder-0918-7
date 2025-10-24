extension String {
    /// Returns a new string with the characters in reverse order
    func reversed() -> String {
        return String(self.reversed())
    }
    
    /// Reverses the string in place by modifying the original string
    mutating func reverse() {
        self = String(self.reversed())
    }
}