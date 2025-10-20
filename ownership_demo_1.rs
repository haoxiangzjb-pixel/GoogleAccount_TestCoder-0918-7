// Rust Ownership Demonstration
// This code shows how Rust's ownership system works with examples

fn main() {
    println!("=== Rust Ownership Demonstration ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1;  // Ownership is moved from s1 to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After move: s1 is no longer valid\n");

    // Example 2: Ownership with functions
    println!("2. Ownership with functions:");
    let s3 = String::from("world");
    println!("Before function call - s3 = {}", s3);
    
    take_ownership(s3);  // s3's ownership is moved to the function
    // println!("After function call - s3 = {}", s3); // This would cause a compile error!
    
    let x = 5;  // Integer values are copied (not moved) since they implement Copy trait
    makes_copy(x);  // x is copied, not moved
    println!("After function call - x = {} (still valid)\n", x);

    // Example 3: Functions that return values
    println!("3. Functions that return values:");
    let s4 = gives_ownership();  // Function returns ownership
    println!("After gives_ownership - s4 = {}", s4);
    
    let s5 = String::from("test");
    println!("Before function call - s5 = {}", s5);
    let s6 = takes_and_gives_back(s5);  // Takes ownership and returns it
    println!("After takes_and_gives_back - s6 = {}", s6);
    println!("s5 is no longer valid\n");

    // Example 4: References and borrowing
    println!("4. References and borrowing:");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // Borrow s7 without taking ownership
    println!("The length of '{}' is {}.\n", s7, len);  // s7 is still valid here

    // Example 5: Mutable references
    println!("5. Mutable references:");
    let mut s8 = String::from("hello");
    println!("Before mutation - s8 = {}", s8);
    change(&mut s8);  // Mutable borrow
    println!("After mutation - s8 = {}", s8);
    println!();
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("In take_ownership function: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy trait)
fn makes_copy(some_integer: i32) {
    println!("In makes_copy function: {}", some_integer);
    // some_integer goes out of scope here, but since i32 implements Copy, nothing special happens
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string  // Return ownership to the caller
}

// Function that takes ownership and then returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // Return ownership to the caller
}

// Function that calculates length using a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference to a String, so it doesn't take ownership
}  // s goes out of scope, but since it doesn't have ownership of the underlying data, nothing happens

// Function that modifies a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");  // Append to the string through the mutable reference
}