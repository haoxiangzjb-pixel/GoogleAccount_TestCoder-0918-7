// Rust Ownership Demonstration
// This program shows how Rust's ownership system works with examples

fn main() {
    println!("=== Rust Ownership Demonstration ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic Ownership Transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1;  // s1's ownership is moved to s2
    // println!("s1 = {}", s1);  // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("s1 is no longer valid after the move\n");

    // Example 2: Ownership with functions
    println!("2. Ownership with Functions:");
    let s3 = String::from("world");
    println!("Before function call - s3 = {}", s3);
    
    take_ownership(s3);  // s3's ownership is moved to the function
    // println!("s3 = {}", s3);  // This would cause a compile error!
    
    let x = 5;  // Integer types implement Copy, so no ownership transfer
    println!("Before function call - x = {}", x);
    make_copy(x);  // x is copied, not moved
    println!("After function call - x = {}", x);  // This works fine
    println!();

    // Example 3: Returning ownership
    println!("3. Returning Ownership:");
    let s4 = String::from("hello");
    println!("Before function - s4 = {}", s4);
    
    let s5 = take_and_return_ownership(s4);  // Ownership is moved and returned
    println!("After function - s5 = {}", s5);
    println!();

    // Example 4: Borrowing (using references)
    println!("4. Borrowing (References):");
    let s6 = String::from("Rust");
    let len = calculate_length(&s6);  // Pass a reference, not ownership
    println!("The length of '{}' is {}.", s6, len);  // s6 is still valid
    println!();

    // Example 5: Mutable borrowing
    println!("5. Mutable Borrowing:");
    let mut s7 = String::from("Hello");
    println!("Before mutation: {}", s7);
    change(&mut s7);  // Pass a mutable reference
    println!("After mutation: {}", s7);
    println!();

    // Example 6: Demonstrating the borrowing rules
    println!("6. Borrowing Rules:");
    let mut s8 = String::from("Ownership");
    
    let r1 = &s8; // immutable reference
    let r2 = &s8; // immutable reference
    println!("r1: {}", r1);
    println!("r2: {}", r2);
    // Can have multiple immutable references at the same time
    
    let r3 = &mut s8; // mutable reference
    println!("r3: {}", r3);
    // After this point, r1 and r2 are no longer valid
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (Copy trait)
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that takes ownership and returns it
fn take_and_return_ownership(a_string: String) -> String {
    println!("Received and processing: {}", a_string);
    a_string  // Return ownership to the caller
}

// Function that borrows a reference to a String
fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference, so it doesn't take ownership
    // No need to return s since we didn't take ownership
}

// Function that mutably borrows a reference
fn change(some_string: &mut String) {
    some_string.push_str(", World!");  // Modify the original string
}