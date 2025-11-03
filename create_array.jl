# Create a multidimensional array in Julia
using Random

# Create a 3D array (4x3x2)
array_3d = Array{Int64, 3}(undef, 4, 3, 2)

# Fill the array with random values
for i in 1:4
    for j in 1:3
        for k in 1:2
            array_3d[i, j, k] = rand(1:100)
        end
    end
end

# Create a random filename
random_name = "array_" * string(rand(UInt64)) * ".dat"

# Save the array to the file using built-in serialize function
using Serialization

open(random_name, "w") do io
    serialize(io, array_3d)
end

println("Created 3D array with dimensions $(size(array_3d))")
println("Saved to file: $random_name")
println("Array contents:")
display(array_3d)