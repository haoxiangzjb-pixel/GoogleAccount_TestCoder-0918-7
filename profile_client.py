"""
Клиент для тестирования сервиса ProfileService.
"""

import grpc
import profile_pb2
import profile_pb2_grpc


def run():
    """Тестирование сервиса получения профиля."""
    # Подключение к серверу
    channel = grpc.insecure_channel('localhost:50051')
    stub = profile_pb2_grpc.ProfileServiceStub(channel)

    # Тест 1: Получение существующего пользователя
    print("=" * 50)
    print("Тест 1: Получение профиля user1")
    print("=" * 50)
    request = profile_pb2.ProfileRequest(user_id="user1")
    response = stub.GetProfile(request)
    
    if response.success:
        print(f"ID: {response.profile.user_id}")
        print(f"Имя: {response.profile.name}")
        print(f"Email: {response.profile.email}")
        print(f"Возраст: {response.profile.age}")
        print(f"Bio: {response.profile.bio}")
    else:
        print(f"Ошибка: {response.error_message}")

    # Тест 2: Получение другого существующего пользователя
    print("\n" + "=" * 50)
    print("Тест 2: Получение профиля user2")
    print("=" * 50)
    request = profile_pb2.ProfileRequest(user_id="user2")
    response = stub.GetProfile(request)
    
    if response.success:
        print(f"ID: {response.profile.user_id}")
        print(f"Имя: {response.profile.name}")
        print(f"Email: {response.profile.email}")
        print(f"Возраст: {response.profile.age}")
        print(f"Bio: {response.profile.bio}")
    else:
        print(f"Ошибка: {response.error_message}")

    # Тест 3: Попытка получить несуществующего пользователя
    print("\n" + "=" * 50)
    print("Тест 3: Получение профиля несуществующего пользователя")
    print("=" * 50)
    request = profile_pb2.ProfileRequest(user_id="unknown_user")
    response = stub.GetProfile(request)
    
    if response.success:
        print(f"ID: {response.profile.user_id}")
        print(f"Имя: {response.profile.name}")
    else:
        print(f"Ошибка: {response.error_message}")

    print("\n" + "=" * 50)
    print("Все тесты завершены!")
    print("=" * 50)


if __name__ == '__main__':
    run()
