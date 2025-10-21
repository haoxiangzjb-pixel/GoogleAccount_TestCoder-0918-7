// Rust所有权概念演示
fn main() {
    // 1. 基本所有权转移示例
    println!("=== 所有权转移示例 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    
    // 以下代码会报错，因为s1的所有权已被转移
    // println!("{}", s1);  // 编译错误！
    println!("s2 = {}", s2);

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 编译错误！s3不再有效

    let x = 5;
    make_copy(x);  // 对于整数等实现了Copy trait的类型，会发生复制而不是移动
    println!("x is still valid: {}", x);  // 这里仍然有效

    // 3. 返回值的所有权转移
    println!("\n=== 返回值的所有权转移 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，然后返回值的所有权转移给s6
    println!("s4 = {}, s6 = {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递s7的引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);  // s7仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("After change: {}", s8);

    // 6. 悬垂引用示例（注释掉，因为这会产生编译错误）
    // let reference_to_nothing = dangle();  // 这行会导致编译错误
    let reference_to_something = no_dangle();
    println!("Got reference: {}", reference_to_something);
}

// 函数获取String的所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 函数获取一个Copy类型的值（如整数）
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy trait，所以只是被复制
}

// 函数返回String的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // 返回值的所有权转移给调用者
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回传入的String的所有权给调用者
}

// 计算字符串长度，使用引用避免获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // s是引用，不拥有所有权，所以不会在离开作用域时被清理
}

// 修改字符串内容，使用可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 演示悬垂引用问题
// fn dangle() -> &String {  // 这个函数会导致编译错误
//     let s = String::from("hello");
//     &s  // 尝试返回局部变量的引用，会导致悬垂引用
// }

// 正确的版本：返回所有权而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s  // 返回String的所有权
}