// Rust Ownership Demo
// This program demonstrates Rust's ownership concepts including:
// 1. Ownership transfer
// 2. Borrowing (immutable and mutable)
// 3. Move semantics

fn main() {
    // Example 1: Basic ownership
    println!("=== Example 1: Basic Ownership ===");
    {
        let s1 = String::from("hello");  // s1 owns the string data
        println!("s1: {}", s1);
        
        let s2 = s1;  // Ownership moves from s1 to s2
        // println!("s1: {}", s1);  // This would cause a compile error!
        println!("s2: {}", s2);
        println!("Ownership moved from s1 to s2\n");
    } // s2 goes out of scope and is dropped

    // Example 2: Ownership with functions
    println!("=== Example 2: Ownership and Functions ===");
    {
        let s3 = String::from("world");
        let len = calculate_length(s3);  // s3 is moved to the function
        // println!("s3: {}", s3);  // This would cause a compile error!
        println!("Length is: {}", len);
        println!("String was moved to function and dropped\n");
    }

    // Example 3: Borrowing (immutable references)
    println!("=== Example 3: Borrowing (Immutable References) ===");
    {
        let s4 = String::from("hello world");
        let len = calculate_length_ref(&s4);  // Pass a reference, no ownership transfer
        println!("s4: {}, length: {}", s4, len);  // s4 is still valid
        println!("String was borrowed, not moved\n");
    }

    // Example 4: Mutable borrowing
    println!("=== Example 4: Mutable Borrowing ===");
    {
        let mut s5 = String::from("hello");
        println!("Before modification: {}", s5);
        change_string(&mut s5);  // Pass a mutable reference
        println!("After modification: {}", s5);
        println!("String was modified through mutable reference\n");
    }

    // Example 5: Multiple immutable references or single mutable reference
    println!("=== Example 5: Borrowing Rules ===");
    {
        let mut s6 = String::from("hello");
        
        // Multiple immutable references are allowed
        let r1 = &s6;
        let r2 = &s6;
        println!("r1: {}, r2: {} (multiple immutable refs)", r1, r2);
        
        // Now we can create a mutable reference, but only after r1 and r2 go out of scope
        let r3 = &mut s6;
        println!("r3: {} (mutable ref)", r3);
        // println!("{}, {}", r1, r2); // This would be an error!
        println!("Demonstrates borrowing rules: either multiple immutable refs OR one mutable ref\n");
    }

    // Example 6: Dangling references (would not compile if uncommented)
    println!("=== Example 6: Preventing Dangling References ===");
    {
        let s7 = String::from("hello");
        println!("Valid string: {}", s7);
        // let reference_to_nothing = dangle(); // This would cause a compile error
        println!("Rust prevents dangling references at compile time\n");
    }

    // Example 7: Cloning to avoid move
    println!("=== Example 7: Cloning to Avoid Move ===");
    {
        let s8 = String::from("clone me");
        let s9 = s8.clone();  // Deep copy, both s8 and s9 are valid
        println!("s8: {}, s9: {}", s8, s9);
        println!("Both variables are valid because of cloning\n");
    }
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()
    // s goes out of scope here and is dropped
}

// Function that borrows (takes a reference to) a String
fn calculate_length_ref(s: &String) -> usize {
    s.len()
    // s is a reference, so it doesn't get dropped when the function ends
}

// Function that takes a mutable reference
fn change_string(s: &mut String) {
    s.push_str(", world!");
    // No ownership transfer, so the original variable can still be used
}

// This function would cause a compile error (dangling reference)
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s  // s goes out of scope, so returning a reference to it would be dangerous
//     // Rust prevents this at compile time
// }