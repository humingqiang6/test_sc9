# Crystal class for managing a queue
class CrystalQueue
  property queue : Array(String)

  def initialize
    @queue = Array(String).new
  end

  # Add an item to the end of the queue
  def enqueue(item : String)
    @queue << item
  end

  # Remove and return the first item from the queue
  def dequeue : String?
    @queue.shift
  end

  # Return the first item without removing it
  def peek : String?
    @queue.first?
  end

  # Check if the queue is empty
  def empty? : Bool
    @queue.empty?
  end

  # Return the size of the queue
  def size : Int32
    @queue.size
  end

  # Clear the queue
  def clear : Nil
    @queue.clear
  end

  # Display the queue contents
  def display : String
    @queue.join(" -> ")
  end
end

# Example usage
queue = CrystalQueue.new
queue.enqueue("First")
queue.enqueue("Second")
queue.enqueue("Third")

puts "Queue: #{queue.display}"
puts "Dequeued: #{queue.dequeue}"
puts "Queue after dequeue: #{queue.display}"
puts "Peek: #{queue.peek}"
puts "Size: #{queue.size}"