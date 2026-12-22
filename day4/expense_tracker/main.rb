require_relative 'expense_tracker'

tracker = ExpenseTracker.new

loop do
puts "EXPENSE TRACKER"
puts "1. Add Expense"
puts "2. View All Expenses"
puts "3. View Total Expenses"
puts "4. Search by Category"
puts "5. Delete Expense"
puts "6. Exit"

print "Enter your choice: "
ch = gets.chomp

begin
case ch
when "1"
print "Enter category: "
cat = gets.chomp

print "Enter amount: "
amt = Float(gets.chomp)

print "Enter description: "
desc = gets.chomp

tracker.add_expense(cat, amt, desc)

when "2"
tracker.show_all

when "3"
tracker.total_expenses

when "4"
print "Enter category: "
cat = gets.chomp

tracker.search_category(cat)

when "5"
print "Enter expense ID: "
id = gets.chomp

tracker.delete_expense(id)

when "6"
puts "Exiting Expense Tracker..."
break

else
puts "Invalid choice. Try again."
end

rescue ArgumentError
puts "Please enter a valid positive number."
end
end
