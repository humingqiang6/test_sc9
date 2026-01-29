namespace java com.example.rpc
namespace py example.rpc

exception NotFoundException {
  1: string message
}

struct User {
  1: required i32 id,
  2: required string name,
  3: string email
}

struct CreateUserService {
  1: required string name,
  2: string email
}

service UserService {
  User getUser(1: i32 id) throws (1: NotFoundException notFound),
  list<User> getAllUsers(),
  User createUser(1: CreateUserService userData),
  bool deleteUser(1: i32 id) throws (1: NotFoundException notFound)
}
