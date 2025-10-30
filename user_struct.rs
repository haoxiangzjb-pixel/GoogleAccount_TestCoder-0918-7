use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем "случайное" имя файла на основе текущего времени
    let start = SystemTime::now();
    let timestamp = start.duration_since(UNIX_EPOCH).expect("Время должен быть после эпохи");
    let random_filename = format!("user_data_{}.txt", timestamp.as_secs());

    // Сохраняем данные в файл в формате, который можно прочитать
    let data = format!("name: {}\nage: {}", user.name, user.age);
    let mut file = File::create(&random_filename).unwrap();
    file.write_all(data.as_bytes()).unwrap();

    println!("Структура пользователя сохранена в файл: {}", random_filename);
    println!("Данные: name: {}, age: {}", user.name, user.age);
}