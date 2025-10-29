/// Структура пользователя с полями имя и возраст
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    println!("Создана структура пользователя:");
    println!("Имя: {}", user.name);
    println!("Возраст: {}", user.age);
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_user_creation() {
        let user = User {
            name: String::from("Test User"),
            age: 25,
        };
        
        assert_eq!(user.name, "Test User");
        assert_eq!(user.age, 25);
    }
}