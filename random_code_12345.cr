# This is a sample Crystal code file that demonstrates using external dependencies
# managed by Shards (Crystal's package manager)

# To use external dependencies, you would typically:
# 1. Add them to shard.yml
# 2. Run `shards install`
# 3. Require them in your code

# Example code that could use external dependencies
require "json"

# Sample class to demonstrate Crystal syntax
class SampleApp
  def initialize(@name : String)
  end
  
  def greet
    "Hello, #{@name}!"
  end
  
  def to_json
    {
      name: @name
    }.to_json
  end
end

# Example usage
app = SampleApp.new("Crystal Developer")
puts app.greet
puts app.to_json

# If you were using external dependencies, you might have something like:
# require "some_dependency"
# SomeDependency.do_something