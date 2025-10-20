// Rust Ownership Concepts Demonstration
// This file shows the core ownership principles in Rust

fn main() {
    // 1. Ownership basics
    println!("=== Ownership Basics ===");
    let s1 = String::from("Hello");
    println!("s1: {}", s1);

    // Move ownership from s1 to s2
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    println!("s2: {}", s2);
    // println!("s1: {}", s1); // This would cause a compile-time error!

    // 2. Ownership and functions
    println!("\n=== Ownership and Functions ===");
    let s3 = String::from("World");
    takes_ownership(s3);  // s3 is moved into the function
    // println!("s3: {}", s3); // This would cause a compile-time error!

    let x = 5;  // i32 implements Copy trait
    makes_copy(x);  // x is copied (not moved) because of Copy trait
    println!("x is still valid: {}", x);  // This works fine!

    // 3. Returning values and ownership
    println!("\n=== Returning Values and Ownership ===");
    let s4 = gives_ownership();
    println!("s4 received from function: {}", s4);

    let s5 = String::from("Transfer");
    let s6 = takes_and_gives_back(s5);  // s5 is moved to function, s6 receives ownership
    println!("s6 received from function: {}", s6);

    // 4. Borrowing (references)
    println!("\n=== Borrowing (References) ===");
    let s7 = String::from("Borrowed");
    let len = calculate_length(&s7);  // Pass reference, not ownership
    println!("Length of '{}' is {} characters", s7, len);  // s7 is still valid

    // 5. Mutable borrowing
    println!("\n=== Mutable Borrowing ===");
    let mut s8 = String::from("Mutable");
    println!("Before mutation: {}", s8);
    change_string(&mut s8);  // Pass mutable reference
    println!("After mutation: {}", s8);

    // 6. Borrowing rules demonstration
    println!("\n=== Borrowing Rules ===");
    let mut s9 = String::from("Borrowing Rules");
    
    // Multiple immutable references are allowed
    let r1 = &s9;
    let r2 = &s9;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now we can create a mutable reference (after immutable ones are done)
    let r3 = &mut s9;
    println!("r3 (mutable): {}", r3);
    
    // 7. Preventing dangling references
    println!("\n=== Preventing Dangling References ===");
    let no_dangle_result = no_dangle();
    println!("Result from no_dangle function: {}", no_dangle_result);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received and will take ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a Copy type (no ownership transfer)
fn makes_copy(some_integer: i32) {
    println!("Received a copy of integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that returns ownership to the caller
fn gives_ownership() -> String {
    let s = String::from("Returned from function");
    s  // Move ownership to the caller
}

// Function that takes and returns ownership
fn takes_and_gives_back(s: String) -> String {
    s  // Return ownership to the caller
}

// Function that borrows a reference (doesn't take ownership)
fn calculate_length(s: &String) -> usize {
    s.len()  // Return length without taking ownership
}  // s goes out of scope, but since it's a reference, nothing happens to the original

// Function that mutably borrows a reference
fn change_string(s: &mut String) {
    s.push_str(" - Changed!");
}  // s goes out of scope, but original String is modified

// Function that correctly returns an owned value instead of a dangling reference
fn no_dangle() -> String {
    let s = String::from("No dangling reference here!");
    s  // Return ownership to the caller
}