num=6
puts "I've stored a no, try guessing it, its b/w 1-10 "
i=gets.to_i
while i!=num
if i<num
puts"its way too lesser than the num i stored "
else
puts"its way too higher than the num i stored "
end
i=gets.to_i
end
if i==num
puts "lessgo u found out that the num=6"
end

