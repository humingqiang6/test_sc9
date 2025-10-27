# Ruby script using blocks to iterate through an array

# Define an array
my_array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts 'Using each block to iterate through array:'
my_array.each do |element|
  puts element
end

puts ''
puts 'Using each_with_index block:'
my_array.each_with_index do |element, index|
  puts "\#{index}: \#{element}"
end

puts ''
puts 'Using map block to transform elements:'
uppercase_array = my_array.map do |element|
  element.upcase
end
puts uppercase_array

puts ''
puts 'Using select block to filter elements:'
long_name_fruits = my_array.select do |element|
  element.length > 5
end
puts long_name_fruits
