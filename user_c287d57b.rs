// Структура пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры User
    let user = User {
        name: String::from("Иван"),
        age: 25,
    };

    // Вывод информации о пользователе
    println!("Имя: {}, Возраст: {}", user.name, user.age);
}
