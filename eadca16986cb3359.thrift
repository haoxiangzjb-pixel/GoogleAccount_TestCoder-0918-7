namespace js UserService
namespace py user_service
namespace java com.example.user

struct User {
  1: i64 id,
  2: string name,
  3: string email,
  4: i32 age,
  5: bool active
}

struct CreateUserRequest {
  1: string name,
  2: string email,
  3: i32 age
}

struct CreateUserResponse {
  1: User user,
  2: bool success
}

struct GetUserRequest {
  1: i64 userId
}

struct GetUserResponse {
  1: User user
}

struct UpdateUserRequest {
  1: i64 userId,
  2: optional string name,
  3: optional string email,
  4: optional i32 age,
  5: optional bool active
}

struct DeleteUserRequest {
  1: i64 userId
}

struct DeleteUserResponse {
  1: bool success
}

struct ListUsersRequest {
  1: i32 limit,
  2: i32 offset
}

struct ListUsersResponse {
  1: list<User> users,
  2: i32 total
}

exception UserNotFoundException {
  1: string message,
  2: i64 userId
}

exception ValidationException {
  1: string message,
  2: string field
}

service UserService {
  CreateUserResponse createUser(1: CreateUserRequest request) throws (1: ValidationException ex),
  
  GetUserResponse getUser(1: GetUserRequest request) throws (1: UserNotFoundException ex),
  
  User updateUser(1: UpdateUserRequest request) throws (1: UserNotFoundException ex, 2: ValidationException ex),
  
  DeleteUserResponse deleteUser(1: DeleteUserRequest request) throws (1: UserNotFoundException ex),
  
  ListUsersResponse listUsers(1: ListUsersRequest request),
  
  bool userExistsByEmail(1: string email),
  
  string healthCheck()
}
