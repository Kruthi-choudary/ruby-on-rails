

# Day 1 
puts "hehe"
puts 3
puts 3 * 3

# Methods
def greet(name)
  puts "#{name} is alive"
end

greet("richa")

class Ditch
  def initialize(name = "world")
    @name = name
  end

  def bye
    puts "bye kiddo #{@name}"
  end

  def hi
    puts "yeeha #{@name}"
  end

  attr_accessor :name
end

dig = Ditch.new("yyy")
dig.bye
dig.hi

puts dig.name
dig.name = "lee"
puts dig.name

class Kid
  def initialize(name = "World")
    @name = name
  end

  def hi
    puts "hi #{@name}"
  end

  def bye
    puts "bye #{@name}"
  end

  attr_accessor :name
end

kid = Kid.new
kid.hi
kid.bye

puts kid.name
kid.name = "ram"
puts kid.name

