fn main() {
    // Create a new vector with integers
    let mut my_vector = Vec::new();
    
    // Add elements to the vector
    my_vector.push(1);
    my_vector.push(2);
    my_vector.push(3);
    my_vector.push(4);
    my_vector.push(5);
    my_vector.push(10); // All elements must be of the same type
    
    // Display the elements
    println!("Elements in the vector:");
    for (index, element) in my_vector.iter().enumerate() {
        println!("Index {}: {}", index, element);
    }
    
    // Show vector length
    println!("Vector length: {}", my_vector.len());
    
    // Generate a random filename (using a random number generated differently)
    let random_filename = format!("vector_output_{}.txt", generate_random_number());
    
    // Write vector contents to file
    use std::fs::File;
    use std::io::Write;
    
    let mut file = File::create(&random_filename).expect("Unable to create file");
    writeln!(file, "Vector contents: {:?}", my_vector).expect("Unable to write to file");
    println!("Vector saved to file: {}", random_filename);
}

// Simple function to generate a pseudo-random number without external dependencies
fn generate_random_number() -> u32 {
    use std::time::SystemTime;
    let since_the_epoch = SystemTime::now()
        .duration_since(SystemTime::UNIX_EPOCH)
        .expect("Time went backwards")
        .as_nanos();
    (since_the_epoch % 100000) as u32
}