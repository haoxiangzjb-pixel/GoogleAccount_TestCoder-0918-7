// Thrift service definition example
namespace java com.example.thrift
namespace py example.thrift

// Define a simple data structure
struct User {
  1: i32 id,
  2: string name,
  3: string email,
  4: bool active = true
}

// Define an exception
exception UserNotFound {
  1: string message
}

// Define the main service with RPC methods
service UserService {
  // Create a new user
  User createUser(1: string name, 2: string email),
  
  // Get user by ID
  User getUser(1: i32 id) throws (1: UserNotFound e),
  
  // Update user information
  bool updateUser(1: User user) throws (1: UserNotFound e),
  
  // Delete user by ID
  bool deleteUser(1: i32 id) throws (1: UserNotFound e),
  
  // Get all users
  list<User> getAllUsers(),
  
  // Check if service is alive
  bool ping(),
  
  // Get server timestamp
  i64 getServerTime()
}