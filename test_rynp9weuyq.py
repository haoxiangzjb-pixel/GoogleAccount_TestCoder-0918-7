def reverse_string(s):
    """Function to reverse a string."""
    return s[::-1]


def test_string_reversal():
    """Test function for string reversal."""
    # Test cases for string reversal
    assert reverse_string("hello") == "olleh"
    assert reverse_string("world") == "dlrow"
    assert reverse_string("") == ""
    assert reverse_string("a") == "a"
    assert reverse_string("12345") == "54321"
    assert reverse_string("Hello, World!") == "!dlroW ,olleH"
    print("All tests passed!")


if __name__ == "__main__":
    test_string_reversal()