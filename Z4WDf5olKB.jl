# Julia script for basic array operations

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate mean
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional operations
array_length = length(arr)
println("Length of array: ", array_length)

array_max = maximum(arr)
println("Maximum value: ", array_max)

array_min = minimum(arr)
println("Minimum value: ", array_min)

# Calculate standard deviation
array_std = std(arr)
println("Standard deviation: ", array_std)

# Calculate median
array_median = median(arr)
println("Median: ", array_median)

# Square each element
squared_arr = arr .^ 2
println("Squared array: ", squared_arr)

# Create a 2D array example
matrix = [1 2 3; 4 5 6; 7 8 9]
println("2D array (matrix):")
println(matrix)

# Sum of all elements in 2D array
matrix_sum = sum(matrix)
println("Sum of all elements in matrix: ", matrix_sum)

# Mean of all elements in 2D array
matrix_mean = mean(matrix)
println("Mean of all elements in matrix: ", matrix_mean)