#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

# Trim username if needed, but standard read is usually fine
USER_ID=$($PSQL "SELECT user_id FROM users WHERE name = '$USERNAME'")

if [[ -z $USER_ID ]]
then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  INSERT_USER_RESULT=$($PSQL "INSERT INTO users(name) VALUES ('$USERNAME')")
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE name='$USERNAME'")
else
  # Using COUNT(*) ensures we don't accidentally get blank values, and COALESCE handles nulls for MIN
  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM game_info WHERE user_id = $USER_ID")
  LEAST_GUESS=$($PSQL "SELECT MIN(number_of_guesses) FROM game_info WHERE user_id = $USER_ID")
  
  # If they exist but have played 0 games, set LEAST_GUESS to 0 or handle it
  if [[ -z $LEAST_GUESS ]]
  then
    LEAST_GUESS=0
  fi

  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $LEAST_GUESS guesses."
fi

# Generate secret number
NUMBER=$(( ($RANDOM % 1000) + 1 ))

echo "Guess the secret number between 1 and 1000:"
GUESS_COUNT=0

while true
do
  read INPUT
  (( GUESS_COUNT++ ))

  # Check if input is an integer
  if [[ ! $INPUT =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
  # Check if correct
  elif [[ $INPUT -eq $NUMBER ]]
  then
    # Insert game stats into database
    INSERT_GAME_RESULT=$($PSQL "INSERT INTO game_info(user_id, number_of_guesses) VALUES($USER_ID, $GUESS_COUNT)")
    
    # Print exact winning message requested
    echo "You guessed it in $GUESS_COUNT tries. The secret number was $NUMBER. Nice job!"
    break
  # Check if higher
  elif [[ $INPUT -lt $NUMBER ]]
  then
    echo "It's higher than that, guess again:"
  # Check if lower
  else
    echo "It's lower than that, guess again:"
  fi
done