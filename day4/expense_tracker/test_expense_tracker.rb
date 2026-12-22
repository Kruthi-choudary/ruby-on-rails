require 'minitest/autorun'
require_relative '../expense_tracker'

class TestExpenseTracker < Minitest::Test

def setup
File.write("expenses.json", "[]")
@tracker = ExpenseTracker.new
end

def teardown
File.write("expenses.json", "[]")
end

def test_add_expense
@tracker.add_expense("Food", 250, "Lunch")

assert_equal 1, @tracker.expenses.length
assert_equal "Food", @tracker.expenses[0].cat
end

def test_total_expenses
@tracker.add_expense("Food", 250, "Lunch")
@tracker.add_expense("Travel", 100, "Bus")

assert_equal 350, @tracker.expenses.sum(&:amt)
end

def test_delete_expense
@tracker.add_expense("Food", 250, "Lunch")
@tracker.delete_expense(1)

assert_equal 0, @tracker.expenses.length
end

def test_invalid_amount
assert_raises(ArgumentError) do
@tracker.add_expense("Food", -100, "Lunch")
end
end

end 
