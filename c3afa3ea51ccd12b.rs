// Структура пользователя с полями имя и возраст
pub struct User {
    pub name: String,
    pub age: u32,
}

impl User {
    // Конструктор для создания нового пользователя
    pub fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_user_creation() {
        let user = User::new(String::from("Alice"), 30);
        assert_eq!(user.name, "Alice");
        assert_eq!(user.age, 30);
    }
}
