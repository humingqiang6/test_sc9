trait MyTrait {
  // Abstract method (no implementation)
  def abstractMethod(x: Int): String
  
  // Another abstract method
  def anotherAbstractMethod(y: String): Int
  
  // Concrete method (with implementation)
  def concreteMethod(): String = {
    "This is a concrete method with implementation"
  }
  
  // Another concrete method
  def anotherConcreteMethod(x: Int, y: Int): Int = {
    x + y
  }
}