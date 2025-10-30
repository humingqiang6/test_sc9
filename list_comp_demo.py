import random
import string

def generate_sequence():
    """Generate a sequence using list comprehension (equivalent to Erlang's list comprehension)"""
    # This is equivalent to [X * 2 || X <- lists:seq(1, 10)] in Erlang
    sequence = [x * 2 for x in range(1, 11)]
    return sequence

def generate_random_filename():
    """Generate a random filename"""
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"sequence_{random_suffix}.txt"

def generate_and_save():
    """Generate sequence and save to a file with random name"""
    sequence = generate_sequence()
    filename = generate_random_filename()
    
    with open(filename, 'w') as f:
        f.write(str(sequence) + '\n')
    
    print(f"Sequence {sequence} saved to file: {filename}")
    return filename

# Run the function
if __name__ == "__main__":
    generate_and_save()