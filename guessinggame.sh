

#!/bin/bash

# Function to count files in the current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Get the actual number of files
file_count=$(count_files)

# Welcome message
echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Initialize the guess
guess=-1

# Repeat until the correct answer is found
while [ "$guess" -ne "$file_count" ]
do
    read -p "Enter your guess: " guess

    # Check the user's answer
    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid positive number."
        guess=-1
    elif [ "$guess" -lt "$file_count" ]; then
        echo "Your guess is too low! Try again."
    elif [ "$guess" -gt "$file_count" ]; then
        echo "Your guess is too high! Try again."
    else
        echo "Congratulations! You guessed the correct number!"
    fi
done

echo "Thank you for playing!"
