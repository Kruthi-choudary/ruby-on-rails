class Expense
attr_accessor :id, :cat, :amt, :desc

def initialize(id, cat, amt, desc)
@id = id
@cat = cat
@amt = amt
@desc = desc
end

def to_h
{
id: @id,
cat: @cat,
amt: @amt,
desc: @desc
}
end

def show
puts "ID: #{@id}"
puts "Category: #{@cat}"
puts "Amount: #{@amt}"
puts "Description: #{@desc}"
end
end
