class Crystal
  def initialize
    @queue = [] of String
  end

  def enqueue(item : String)
    @queue << item
    puts "Added '#{item}' to queue"
  end

  def dequeue : String?
    if @queue.empty?
      puts "Queue is empty"
      return nil
    else
      item = @queue.shift
      puts "Removed '#{item}' from queue"
      return item
    end
  end

  def peek : String?
    if @queue.empty?
      puts "Queue is empty"
      return nil
    else
      return @queue.first
    end
  end

  def size : Int32
    return @queue.size
  end

  def empty? : Bool
    return @queue.empty?
  end

  def display
    if @queue.empty?
      puts "Queue is empty"
    else
      puts "Current queue: #{@queue.join(' -> ')}"
    end
  end
end

# Example usage:
# crystal = Crystal.new
# crystal.enqueue("First")
# crystal.enqueue("Second")
# crystal.display
# crystal.dequeue
# crystal.display