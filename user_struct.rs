use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use rand::distributions::Alphanumeric;
use rand::{thread_rng, Rng};

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_string: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    
    let filename = format!("user_data_{}.txt", random_string);
    
    // Сериализуем структуру в строку
    let user_data = format!("Name: {}, Age: {}", user.name, user.age);
    
    // Сохраняем в файл
    let mut file = File::create(&filename)?;
    file.write_all(user_data.as_bytes())?;
    
    println!("Данные пользователя сохранены в файл: {}", filename);
    
    Ok(())
}