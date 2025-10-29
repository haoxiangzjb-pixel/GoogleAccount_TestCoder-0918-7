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

fn main() -> Result<(), Box<dyn std::error::Error>> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    
    let filename = format!("{}.bin", random_filename);

    // Сериализуем структуру и записываем в файл
    let serialized_data = bincode::serialize(&user)?;
    let mut file = File::create(&filename)?;
    file.write_all(&serialized_data)?;

    println!("Структура пользователя сохранена в файл: {}", filename);
    println!("Имя: {}, Возраст: {}", user.name, user.age);

    Ok(())
}