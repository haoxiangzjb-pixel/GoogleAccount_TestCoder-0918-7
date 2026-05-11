namespace js user_service
namespace py user_service
namespace java com.example.user

struct User {
  1: i32 id,
  2: string name,
  3: string email,
  4: i32 age,
  5: bool active,
}

struct CreateUserRequest {
  1: string name,
  2: string email,
  3: i32 age,
}

struct CreateUserResponse {
  1: User user,
  2: bool success,
  3: optional string error_message,
}

struct GetUserRequest {
  1: i32 user_id,
}

struct GetUserResponse {
  1: optional User user,
  2: bool found,
}

struct UpdateUserRequest {
  1: i32 user_id,
  2: optional string name,
  3: optional string email,
  4: optional i32 age,
}

struct DeleteUserRequest {
  1: i32 user_id,
}

struct DeleteUserResponse {
  1: bool success,
  2: optional string error_message,
}

exception UserNotFoundException {
  1: string message,
  2: i32 user_id,
}

exception ValidationException {
  1: string message,
  2: string field,
}

service UserService {
  /**
   * Creates a new user and returns the created user object
   */
  CreateUserResponse createUser(1: CreateUserRequest request) throws (
    1: ValidationException validation_error,
  ),

  /**
   * Gets a user by ID
   */
  GetUserResponse getUser(1: GetUserRequest request) throws (
    1: UserNotFoundException not_found,
  ),

  /**
   * Updates an existing user
   */
  User updateUser(1: UpdateUserRequest request) throws (
    1: UserNotFoundException not_found,
    2: ValidationException validation_error,
  ),

  /**
   * Deletes a user by ID
   */
  DeleteUserResponse deleteUser(1: DeleteUserRequest request) throws (
    1: UserNotFoundException not_found,
  ),

  /**
   * Lists all users with pagination
   */
  list<User> listUsers(1: i32 offset, 2: i32 limit),

  /**
   * Checks if a user exists by email
   */
  bool userExistsByEmail(1: string email),

  /**
   * Health check endpoint
   */
  string healthCheck(),
}
