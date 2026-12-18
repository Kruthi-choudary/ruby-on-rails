#!/usr/bin/env ruby
class Hello
attr_accessor :names
def initialize(names="World")
@names=names
end
def l
if @names.nil?
puts "."
elsif @names.respond_to?("each")
@names.each do|name|
puts "hello #{name}"
end
else
puts "hellow #{@names}"
end
end
end

if __FILE__ ==$0
h=Hello.new
h.l
h.names=["ab","ac","ad"]
h.l
h.names="abc"
h.l
h.names=nil
h.l
end

