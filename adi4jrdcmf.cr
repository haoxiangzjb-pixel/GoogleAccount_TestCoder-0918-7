# Crystal class to manage a queue
class Crystal
  def initialize
    @queue = [] of String
  end

  # Add an item to the end of the queue
  def enqueue(item)
    @queue << item
    puts "Added #{item} to queue"
  end

  # Remove and return the first item from the queue
  def dequeue
    if @queue.empty?
      puts "Queue is empty"
      return nil
    else
      item = @queue.shift
      puts "Removed #{item} from queue"
      return item
    end
  end

  # Check the first item in the queue without removing it
  def peek
    if @queue.empty?
      puts "Queue is empty"
      return nil
    else
      return @queue.first
    end
  end

  # Check if the queue is empty
  def empty?
    @queue.empty?
  end

  # Get the size of the queue
  def size
    @queue.size
  end

  # Display all items in the queue
  def display
    if @queue.empty?
      puts "Queue is empty"
    else
      puts "Queue contents: #{@queue.join(' -> ')}"
    end
  end
end

# Example usage:
# queue = Crystal.new
# queue.enqueue("first")
# queue.enqueue("second")
# queue.display
# queue.dequeue
# queue.display