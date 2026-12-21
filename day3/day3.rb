arr=[1,3,5,7,6,2,4]
arr.each do |m| puts m*m\
end
def cal(a,b)\
  yield(a,b)\
end
cal do |a,b| puts a+b \
end
def av\
  yield(a,b)\
end
av do |a,b| puts a+b\
end
def av\
  yield(1,2)\
end
av do |a,b| puts a+b\
end
av do |a,b| puts a*b\
end
class Student\
  def initialize(name,age)\
    @name=mame\
    @age=age\
  end\
  def grade\
    puts "he is third grade"\
  end\
  def section \
    puts "hello world"\
  end\
end\
class Kidd < Student\
  def marks(n)\
    puts "he got #{n} marks"\
  end\
end\
\
kid=Kidd.new("ab",33)
class Student\
  attr_accessor :name,:age\
  def initialize(name,age)\
    @name=name\
    @age=age\
  end\
  def grade\
    puts "he is third grade"\
  end\
  def section \
    puts "hello world"\
  end\
end\
class Kidd < Student\
  def marks(n)\
    puts "he got #{n} marks"\
  end\
end\
kid=Kidd.new("ab",33)
kid.marks(3)
kid.grade
class Student\
  attr_accessor :name,:age\
  def initialize(name,age)\
    @name=name\
    @age=age\
  end\
  include Name\
  def grade\
    puts "he is third grade"\
  end\
  def section \
    puts "hello world"\
  end\
end\
class Kid\
  attr_accessor :name, :age\
  def in
module Name\
  def n(namee)\
    puts"the student name is #{namee}"\
  end\
end
class Student\
  attr_accessor :name,:age\
  def initialize(name,age)\
    @name=name\
    @age=age\
  end\
  include Name\
  def grade\
    puts "he is third grade"\
  end\
  def section \
    puts "hello world"\
  end\
end\
class Kid\
  attr_accessor :name, :age\
  def initialize(name,age)\
    @name=name\
    @age=age\
  end\
  include Name\
  def define\
    puts "he is still a kid"\
  end\
end
stud=Student.new("as",2)
kid=Kid.new("asd",4)
module Name\
  def n(namee)\
    puts"the student name is #{namee}"\
  end\
end
kid=Kid.new("asd",4)
stud=Student.new("as",2)
stud.n("ddd")
stud=Student.new("as",2)
kid.n("sssss")
exit
