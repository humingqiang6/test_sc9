# Generate a random Ruby script file with array iteration using blocks

# Create the content for the Ruby script
script_content = <<~RUBY
  # Ruby script to iterate through an array using blocks and print elements

  # Define an array
  array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

  # Using each block to iterate and print elements
  puts "Using each block:"
  array.each do |element|
    puts element
  end

  puts "\\\\nUsing each_with_index block:"
  array.each_with_index do |element, index|
    puts "Index #{index}: #{element}"
  end

  puts "\\\\nUsing map block:"
  doubled = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
  puts "Doubled numeric values: #{doubled}"

  puts "\\\\nUsing select block:"
  selected = array.select { |item| item.is_a?(String) }
  puts "Selected string values: #{selected}"
RUBY

# Generate a random filename
random_filename = "array_iteration_#{rand(1000..9999)}.rb"

# Write the content to the randomly named file
File.write(random_filename, script_content)

puts "Ruby script saved to: #{random_filename}"