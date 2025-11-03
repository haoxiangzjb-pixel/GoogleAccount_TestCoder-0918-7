enum ColorOption {
    case red
    case green
    case blue
    case custom(Int, Int, Int) // RGB values
    case named(String, Int) // Name and brightness
}

// Example usage:
let color1 = ColorOption.red
let color2 = ColorOption.custom(255, 128, 0)
let color3 = ColorOption.named("Azure", 80)

print("Color examples:")
print(color1)
print(color2)
print(color3)