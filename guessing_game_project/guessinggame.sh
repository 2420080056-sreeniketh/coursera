#!/usr/bin/env bash

# Function to count number of files
function get_file_count {
    echo $(ls -1 | wc -l)
}

# Store correct answer
correct_count=$(get_file_count)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"
read guess

# Loop until correct guess
while [[ $guess -ne $correct_count ]]
do
    if [[ $guess -gt $correct_count ]]
    then
        echo "Too high! Try again:"
    else
        echo "Too low! Try again:"
    fi
    read guess
done

echo "🎉 Congratulations! $guess is the correct answer! 🎉"
