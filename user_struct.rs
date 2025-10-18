use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    let user = User {
        name: "Alice".to_string(),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_id = rand::random::<u32>();
    let filename = format!("user_data_{}.txt", random_id);

    // Сохраняем данные в файл
    let serialized = serde_json::to_string(&user).unwrap();
    let mut file = File::create(&filename).unwrap();
    file.write_all(serialized.as_bytes()).unwrap();

    println!("User data saved to file: {}", filename);
}