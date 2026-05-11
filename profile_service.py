"""
Сервис Protocol Buffers для получения профиля пользователя.
"""

import grpc
from concurrent import futures
import profile_pb2
import profile_pb2_grpc


class ProfileServiceServicer(profile_pb2_grpc.ProfileServiceServicer):
    """Реализация сервиса ProfileService."""

    def __init__(self):
        # Пример данных пользователей
        self.profiles = {
            "user1": {
                "user_id": "user1",
                "name": "Иван Иванов",
                "email": "ivan@example.com",
                "age": 30,
                "bio": "Разработчик программного обеспечения"
            },
            "user2": {
                "user_id": "user2",
                "name": "Мария Петрова",
                "email": "maria@example.com",
                "age": 25,
                "bio": "Дизайнер UX/UI"
            },
            "user3": {
                "user_id": "user3",
                "name": "Алексей Сидоров",
                "email": "alexey@example.com",
                "age": 35,
                "bio": "Менеджер проектов"
            }
        }

    def GetProfile(self, request, context):
        """Получить профиль пользователя по ID."""
        user_id = request.user_id
        
        if user_id in self.profiles:
            profile_data = self.profiles[user_id]
            profile = profile_pb2.Profile(
                user_id=profile_data["user_id"],
                name=profile_data["name"],
                email=profile_data["email"],
                age=profile_data["age"],
                bio=profile_data["bio"]
            )
            return profile_pb2.ProfileResponse(
                success=True,
                profile=profile,
                error_message=""
            )
        else:
            return profile_pb2.ProfileResponse(
                success=False,
                profile=None,
                error_message=f"Пользователь с ID {user_id} не найден"
            )


def serve():
    """Запуск gRPC сервера."""
    server = grpc.server(futures.ThreadPoolExecutor(max_workers=10))
    profile_pb2_grpc.add_ProfileServiceServicer_to_server(
        ProfileServiceServicer(), server
    )
    server.add_insecure_port('[::]:50051')
    server.start()
    print("Сервер запущен на порту 50051")
    server.wait_for_termination()


if __name__ == '__main__':
    serve()
