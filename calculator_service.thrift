// Serviço Thrift com métodos de RPC

namespace java com.example.thrift.service
namespace py thrift_service
namespace cpp thrift.service

/**
 * Serviço de cálculos básicos
 */
service Calculator {
  /**
   * Soma dois números inteiros
   */
  i32 add(1: i32 num1, 2: i32 num2),
  
  /**
   * Subtrai dois números inteiros
   */
  i32 subtract(1: i32 num1, 2: i32 num2),
  
  /**
   * Multiplica dois números inteiros
   */
  i32 multiply(1: i32 num1, 2: i32 num2),
  
  /**
   * Divide dois números inteiros
   */
  double divide(1: i32 num1, 2: i32 num2),
}

/**
 * Estrutura para representar um usuário
 */
struct User {
  1: required i32 id,
  2: required string username,
  3: optional string email,
  4: optional i32 age,
}

/**
 * Serviço de gerenciamento de usuários
 */
service UserService {
  /**
   * Cria um novo usuário
   */
  bool createUser(1: User user),
  
  /**
   * Busca usuário por ID
   */
  User getUser(1: i32 userId),
  
  /**
   * Atualiza informações do usuário
   */
  bool updateUser(1: User user),
  
  /**
   * Deleta usuário
   */
  bool deleteUser(1: i32 userId),
  
  /**
   * Lista todos os usuários
   */
  list<User> getAllUsers(),
}