use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use rand::Rng;

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let mut rng = rand::thread_rng();
    let random_id: u32 = rng.gen();
    let filename = format!("user_data_{}.json", random_id);

    // Сохраняем данные в файл
    let serialized = serde_json::to_string(&user).unwrap();
    let mut file = File::create(&filename).unwrap();
    file.write_all(serialized.as_bytes()).unwrap();

    println!("User data saved to file: {}", filename);
}
