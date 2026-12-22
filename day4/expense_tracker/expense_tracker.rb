require_relative 'expense'
require 'json'

class ExpenseTracker
attr_accessor :expenses

def initialize
@expenses = []
load_expenses
end

def add_expense(cat, amt, desc)
raise ArgumentError, "Invalid amount" unless amt.to_f > 0

id = @expenses.empty? ? 1 : @expenses.last.id + 1

exp = Expense.new(id, cat, amt.to_f, desc)
@expenses.push(exp)

save_expenses

puts "Expense added successfully!"
end

def show_all
if @expenses.empty?
puts "No expenses found."
return
end

@expenses.each do |exp|
puts "-------------------"
exp.show
end
end

def total_expenses
total = @expenses.sum(&:amt)
puts "Total expenses: #{total}"
total
end

def search_category(cat)
res = @expenses.select do |exp|
exp.cat.downcase == cat.downcase
end

if res.empty?
puts "No expenses found for this category."
else
res.each(&:show)
end
end

def delete_expense(id)
exp = @expenses.find { |e| e.id == id.to_i }

if exp
@expenses.delete(exp)
save_expenses
puts "Expense deleted successfully!"
else
puts "Expense not found."
end
end

def save_expenses
data = @expenses.map(&:to_h)
File.write("expenses.json", JSON.pretty_generate(data))
end

def load_expenses
return unless File.exist?("expenses.json")
return if File.zero?("expenses.json")

data = JSON.parse(File.read("expenses.json"))

@expenses = data.map do |item|
Expense.new(
item["id"],
item["cat"],
item["amt"],
item["desc"]
)
end

rescue JSON::ParserError
puts "Invalid JSON file. Starting with an empty expense list."
@expenses = []
end
end
