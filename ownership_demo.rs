// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1; // 所有权从s1转移到s2，s1不再有效
    // println!("{}", s1); // 这行会报错，因为s1的所有权已经转移
    println!("s2 = {}", s2);

    // 2. 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3的所有权转移到函数内部
    // println!("{}", s3); // 这行会报错，因为s3的所有权已经转移

    let x = 5;
    make_copy(x); // x是基本类型，实现了Copy trait，所以不会转移所有权
    println!("x is still usable: {}", x); // x仍然可用

    // 3. 返回值的所有权转移
    println!("\n=== 返回值的所有权转移 ===");
    let s4 = gives_ownership(); // 函数返回值的所有权转移给s4
    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5); // s5的所有权转移给函数，然后返回值的所有权转移给s6
    println!("s4 = {}, s6 = {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 传递s7的引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len); // s7仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 传递可变引用
    println!("After change: {}", s8);

    // 6. 悬垂引用（会编译错误，所以注释掉）
    // let reference_to_nothing = dangle(); // 这会报错
    let correct_reference = no_dangle(); // 正确的做法是返回所有权
    println!("Correct reference: {}", correct_reference);
}

// 函数获取String的所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 函数获取基本类型的值（Copy类型）
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为是Copy类型，所以不会发生移动
}

// 函数返回String的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回值的所有权转移给调用者
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权给调用者
}

// 计算字符串长度的函数，接收引用（借用）
fn calculate_length(s: &String) -> usize {
    s.len() // 通过引用访问值，不获取所有权
} // s是引用，所以不会释放任何内容

// 修改字符串的函数，接收可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}

// 悬垂引用示例（注释掉，因为这会产生编译错误）
/*
fn dangle() -> &String {
    let s = String::from("hello");
    &s // 尝试返回局部变量的引用，这会导致悬垂引用
}
*/

// 正确的返回方式，返回所有权而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s // 返回所有权
}