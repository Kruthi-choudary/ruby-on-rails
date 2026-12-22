begin
  def div(a)
    return 10/a
  end
rescue
  puts "smtg went wrong"
end

div(10)
div(0)

def div(a)
  begin
    puts #{10/a}
  rescue
    puts "smtg went wrong"
  end
end

def div(a)
  begin
    b=10/a
  rescue ZeroDivisionError
    puts "division by zero"
  rescue ArgumentError
    puts "pls enter the parameter value"
  else
    puts "#{b]"
  end
end

div(1)
div(0)
div()
div

def div(a=nill)
  begin
    b=10/a
  rescue ZeroDivisionError
    puts "division by zero"
  rescue ArgumentError
    puts "pls enter the parameter value"
  else
    puts "#{b}"
  end
end

def div(a=nil)
  begin
    b=10/a
  rescue ZeroDivisionError
    puts "division by zero"
  rescue TypeError
    puts "pls enter the parameter value"
  else
    puts "#{b}"
  end
end

div()
div(0)

ensure
  puts "bsb"

a=18
if a<19
  raise puts "error "
end

raise "error "

raise ArgumentError
