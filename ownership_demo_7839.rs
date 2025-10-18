// Rust Ownership Demonstration
// This file shows how Rust's ownership system works with various examples

fn main() {
    println!("=== Rust Ownership Demonstration ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic Ownership Transfer:");
    let s1 = String::from("hello");
    println!("Original string: {}", s1);
    
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("s1: {}", s1); // This would cause a compile error!
    println!("s2: {}", s2);
    println!("After move - s1 is no longer accessible\n");

    // Example 2: Function ownership transfer
    println!("2. Ownership Transfer to Functions:");
    let s3 = String::from("world");
    println!("Before function call: {}", s3);
    
    take_ownership(s3); // s3 is moved into the function
    // println!("s3: {}", s3); // This would cause a compile error!
    println!("After function call - s3 is no longer accessible\n");

    // Example 3: Function returning ownership
    println!("3. Functions Returning Ownership:");
    let s4 = String::from("rust");
    println!("Before function: {}", s4);
    
    let s5 = give_ownership(s4); // s4 is moved to the function, returned to s5
    println!("After function: {}", s5);
    println!("s4 is no longer accessible\n");

    // Example 4: Borrowing (references)
    println!("4. Borrowing (References):");
    let s6 = String::from("borrowed");
    println!("Original string: {}", s6);
    
    let len = calculate_length(&s6); // &s6 creates a reference to s6
    println!("Length of '{}' is: {}", s6, len); // s6 is still valid here
    println!("After borrowing - s6 is still accessible\n");

    // Example 5: Mutable borrowing
    println!("5. Mutable Borrowing:");
    let mut s7 = String::from("hello");
    println!("Before mutation: {}", s7);
    
    change(&mut s7); // &mut s7 creates a mutable reference
    println!("After mutation: {}", s7);
    println!();

    // Example 6: Multiple immutable references vs mutable reference
    println!("6. Borrowing Rules:");
    let mut s8 = String::from("rules");
    
    // Multiple immutable references are allowed
    let r1 = &s8;
    let r2 = &s8;
    println!("r1: {}, r2: {} (multiple immutable refs allowed)", r1, r2);
    
    // But we can't have a mutable reference while immutable ones exist
    // let r3 = &mut s8; // This would cause a compile error!
    
    // We can create a mutable reference after immutable ones go out of scope
    let r3 = &mut s8;
    println!("r3: {} (mutable ref after immutable refs)", r3);
    println!();

    println!("=== End of Ownership Demonstration ===");
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("  Inside take_ownership function: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that gives ownership of a String
fn give_ownership(some_string: String) -> String {
    println!("  Inside give_ownership function: {}", some_string);
    some_string // Return ownership to the caller
}

// Function that borrows a reference to a String (no ownership transfer)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so no ownership is transferred
} // s goes out of scope here, but nothing happens since no ownership was transferred

// Function that mutably borrows a string
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // Modify the original string through the mutable reference
}