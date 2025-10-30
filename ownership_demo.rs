fn main() {
    // 演示Rust所有权概念
    
    // 1. 所有权转移 (Move)
    println!("=== 所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1); // 这行会报错，因为s1的所有权已经被转移
    println!("s2: {}", s2);
    
    // 2. 克隆 (Clone)
    println!("\n=== 克隆 ===");
    let s3 = String::from("world");
    let s4 = s3.clone(); // 创建s3的深拷贝，s3和s4都有各自的数据
    println!("s3: {}, s4: {}", s3, s4);
    
    // 3. 函数参数的所有权
    println!("\n=== 函数参数的所有权 ===");
    let s5 = String::from("ownership");
    takes_ownership(s5); // s5的所有权被转移到函数内部
    // println!("{}", s5); // 这行会报错
    
    let x = 5;
    makes_copy(x); // x是Copy类型，会被复制而不是移动
    println!("x is still available: {}", x); // x仍然可用
    
    // 4. 返回值的所有权
    println!("\n=== 返回值的所有权 ===");
    let s6 = gives_ownership(); // 函数返回值的所有权被转移到s6
    println!("s6: {}", s6);
    
    let s7 = String::from("returned");
    let s8 = takes_and_gives_back(s7); // s7的所有权被转移给函数，然后返回值的所有权被转移到s8
    println!("s8: {}", s8);
    
    // 5. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s9 = String::from("hello");
    let len = calculate_length(&s9); // 使用引用，不转移所有权
    println!("The length of '{}' is {}.", s9, len); // s9仍然有效
    
    // 可变引用
    let mut s10 = String::from("hi");
    change(&mut s10); // 使用可变引用
    println!("s10 after change: {}", s10);
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 函数接收Copy类型的值
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy，所以只是被复制
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回值的所有权被转移给调用者
}

// 函数接收并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 接收所有权，然后返回所有权
}

// 使用引用（借用）
fn calculate_length(s: &String) -> usize {
    s.len() // 不会获取所有权，只是借用
    // s离开作用域，但因为没有所有权，所以不丢弃任何值
}

// 使用可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}