class CrystalQueue
  def initialize
    @queue = [] of String
  end

  def enqueue(item : String)
    @queue.push(item)
  end

  def dequeue : String?
    @queue.shift
  end

  def peek : String?
    @queue.first?
  end

  def size : Int32
    @queue.size
  end

  def empty? : Bool
    @queue.empty?
  end

  def clear
    @queue.clear
  end

  def display
    puts @queue.join(", ")
  end
end

# Example usage:
# queue = CrystalQueue.new
# queue.enqueue("first")
# queue.enqueue("second")
# queue.enqueue("third")
# queue.display # => "first, second, third"
# puts queue.dequeue # => "first"
# puts queue.size # => 2