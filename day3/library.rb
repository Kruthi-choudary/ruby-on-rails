class Book
attr_accessor :name, :author, :id, :aval
def initialize(name, author, id, aval)
@name=name
@author=author
@id=id
@aval=aval
end
def show
puts "printing the book details"
puts "book_name : #{@name}\nbook_author : #{@author} \nbook_id : #{@id}\n availability : #{@aval}"
end

def borrow
if @aval==false
puts "sorry that book is not available"
puts "pls pick another book"
else
@aval=false
puts "thank you, pls return it before the deadline"
end 
end

def book_return
@aval=true
puts "thank you returnig before the deadline"
end
end

class Library
attr_accessor :books
def initialize
@books=[]
end
def add_book(name,author,id)
b1=Book.new(name,author,id,true)
@books.push(b1)
end

def show_all
@books.each do |book| 
puts "name: #{book.name}  author: #{book.author}  id:  #{book.id}  aval:  #{book.aval}"
end
end

def search_id(id)
book=@books.find do |b|
b.id==id end
if book
book.show
else
puts "pls enter a valid id"
end
end

def borrow(id)
book=@books.find do |b|
b.id==id end
if book
book.borrow
else
puts "pls enter a valid id"
end
end

def book_return(id)
book=@books.find do |b|
b.id==id
end
if book
book.book_return
else
puts "pls enter a valid id"
end
end

def avail_books
avail=@books.select do |book|
book.aval==true
end
avail.each do |book|
book.show
end
end


class Fiction < Book
def initialize (name,author,id,aval,genre)
super(name,author,id,true)
@genre=genre
end
def show_genre
puts "genre: #{@genre}"
end
end
end

library = Library.new

while 1
puts " LIBRARY MANAGEMENT SYSTEM"
puts "1. Add Book"
puts "2. Show All Books"
puts "3. Search Book"
puts "4. Borrow Book"
puts "5. Return Book"
puts "6. Show Available Books"
puts "7. Exit"

print "\nEnter your choice: "
choice = gets.chomp.to_i

case choice

when 1
print "Enter book name: "
name = gets.chomp
print "Enter author name: "
author = gets.chomp
print "Enter book ID: "
id = gets.chomp.to_i
library.add_book(name, author, id)
puts "Book added"

when 2
library.show_all

when 3
print "Enter book ID: "
id = gets.chomp.to_i
library.search_id(id)

when 4
print "Enter book ID to borrow: "
id = gets.chomp.to_i
library.borrow(id)

when 5
print "Enter book ID to return: "
id = gets.chomp.to_i
library.book_return(id)

when 6
library.avail_books

when 7
break

else
puts "Enter valid choice"
end
end
