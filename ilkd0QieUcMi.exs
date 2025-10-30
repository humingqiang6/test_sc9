# Elixir script demonstrating list operations: creation, filtering, and mapping

# Create a list
original_list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

IO.puts("Original list:")
IO.inspect(original_list)

# Filter the list to get only even numbers
filtered_list = Enum.filter(original_list, fn x -> rem(x, 2) == 0 end)

IO.puts("\nFiltered list (even numbers only):")
IO.inspect(filtered_list)

# Map the filtered list to square each element
mapped_list = Enum.map(filtered_list, fn x -> x * x end)

IO.puts("\nMapped list (squares of even numbers):")
IO.inspect(mapped_list)

# Another example: filter numbers greater than 5 and then map to their cubes
complex_operation = original_list
  |> Enum.filter(&(&1 > 5))
  |> Enum.map(&(&1 * &1 * &1))

IO.puts("\nComplex operation (cubes of numbers greater than 5):")
IO.inspect(complex_operation)

# Summary
IO.puts("\nSummary:")
IO.puts("Original list length: #{length(original_list)}")
IO.puts("Filtered list length: #{length(filtered_list)}")
IO.puts("Mapped list length: #{length(mapped_list)}")
