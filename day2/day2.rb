	Student=
	[{"name"=>"aa","marks"=> [10,20,30],"roll"=>1},
	{"name"=>"ad","marks"=> [11,21,32],"roll"=>2},
	{"name"=>"ac","marks"=> [11,22,33],"roll"=>3},
	{"name"=>"aa","marks"=> [10,2,9],"roll"=>4}]
	
	
	def show
	puts"printing all students details"
	i=Student.length
	for k in i.downto(1)
	puts "name: #{Student[k-1]["name"]} 	total marks :#{Student[k-1]["marks"][0]+ Student[k-1]["marks"][1]+Student[k-1]["marks"][2]}	roll no: #{Student[k-1]["roll"]}"
	end
	end


	def tot(stud)
	s=0
	stud["marks"].each do |n| s=s+n
	end
	return s
	end

	def grade(k)
	stud=Student.find do |s| s["name"]==k
	
	end
	if stud.nil?
	puts"enter valid name"
	return
	end
	g=tot(stud)
	if g<59
	puts "Sorry #{stud["roll"]} has failed "
	else 
	puts "#{stud["roll"]} has passed by scoring greating than required total"
	end
	end
	def add
	stud={}
	puts "enter name"
	stud["name"]=gets.chomp
	puts "enter marks"
	stud["marks"]=[]
	for i in 0..2
	stud["marks"][i]=gets.to_i
	end
	puts "enter roll"
	stud["roll"]=gets.to_i
	Student.push(stud)
	end
	
	while 1
	puts" select \n1.show all records\n2.average of all rrecords\n3.grade of a particular student\n4. add a new student record\n5.exit"
	ind=gets.to_i
	case ind
	when 1 then show

	when 2 then
	for k in 0.upto(Student.length-1)
	puts  "#{Student[k]["name"]} = #{tot(Student[k])/3}"
	end

	when 3 then
	puts "enter the stud name"
	k=gets.chomp
	grade(k)

	when 4 then add

	when 5 then break
	
	else 
	puts "enter valid input"
	end
	end
