#!/bin/bash

# Database connection
DB="number_guess"
PSQL="psql --username=freecodecamp --dbname=$DB -t -A -q -c"

# Prompt for username
echo -n "Enter your username: "
read username

# Ensure username <= 22 characters
while [ ${#username} -gt 22 ]; do
  echo -n "Enter your username: "
  read username
done

# Query user data from database
user_data=$($PSQL "SELECT username,games_played,best_game FROM users WHERE username='$username';")
user_data=$(echo $user_data | xargs)  # trim whitespace

if [[ -z $user_data ]]; then
  # New user
  echo "Welcome, $username! It looks like this is your first time here."
  # Insert new user with 0 games and NULL best_game
  $PSQL "INSERT INTO users(username,games_played) VALUES('$username',0);"
else
  # Returning user
  IFS="|" read db_username games_played best_game <<< "$user_data"
  db_username=$(echo $db_username | xargs)
  games_played=$(echo $games_played | xargs)
  best_game=$(echo $best_game | xargs)

  # If best_game is empty (NULL), set to 0
  if [[ -z $best_game ]]; then
    best_game=0
  fi

  # Print returning user message
  echo "Welcome back, $db_username! You have played $games_played games, and your best game took $best_game guesses."
fi

# Generate random secret number 1–1000
secret_number=$(( RANDOM % 1000 + 1 ))
number_of_guesses=0

# Start guessing loop
echo -n "Guess the secret number between 1 and 1000: "
while true; do
  read guess
  ((number_of_guesses++))

  # Validate integer input
  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo -n "That is not an integer, guess again: "
    continue
  fi

  # Check guess
  if [ "$guess" -eq "$secret_number" ]; then
    echo "You guessed it in $number_of_guesses tries. The secret number was $secret_number. Nice job!"

    # ----- DATABASE UPDATE -----
    if [[ -z $user_data ]]; then
      # New user: set games_played=1, best_game=number_of_guesses
      $PSQL "UPDATE users SET games_played=1, best_game=$number_of_guesses WHERE username='$username';"
    else
      # Returning user
      ((games_played++))
      if [[ $best_game -eq 0 || $number_of_guesses -lt $best_game ]]; then
        # New best score
        $PSQL "UPDATE users SET games_played=$games_played, best_game=$number_of_guesses WHERE username='$username';"
      else
        # No new best score
        $PSQL "UPDATE users SET games_played=$games_played WHERE username='$username';"
      fi
    fi
    # ----------------------------
    break
  elif [ "$guess" -lt "$secret_number" ]; then
    echo -n "It's higher than that, guess again: "
  else
    echo -n "It's lower than that, guess again: "
  fi
done
