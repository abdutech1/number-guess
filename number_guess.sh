#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
GUESS_COUNT=0

echo "Enter your username:"
read USERNAME

# Max 22 characters
USERNAME=${USERNAME:0:22}

# Check if user exists
USER_DATA=$($PSQL "SELECT games_played, best_game FROM players WHERE username='$USERNAME'")

if [[ -z $USER_DATA ]]
then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  $PSQL "INSERT INTO players(username, games_played, best_game) VALUES('$USERNAME', 0, NULL)" > /dev/null
  GAMES_PLAYED=0
  BEST_GAME=""
else
  GAMES_PLAYED=$(echo $USER_DATA | cut -d'|' -f1)
  BEST_GAME=$(echo $USER_DATA | cut -d'|' -f2 | tr -d '[:space:]')

  if [[ -z $BEST_GAME ]]
  then
    BEST_GAME_DISPLAY=0
  else
    BEST_GAME_DISPLAY=$BEST_GAME
  fi

  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME_DISPLAY guesses."
fi

echo "Guess the secret number between 1 and 1000:"

while true
do
  read GUESS
  ((GUESS_COUNT++))

  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi

  if [[ $GUESS -eq $SECRET_NUMBER ]]
  then
    echo "You guessed it in $GUESS_COUNT tries. The secret number was $SECRET_NUMBER. Nice job!"

    # Update games played
    $PSQL "UPDATE players SET games_played = games_played + 1 WHERE username='$USERNAME'" > /dev/null

    # Update best_game if first win or new record
    if [[ -z $BEST_GAME ]] || [[ $GUESS_COUNT -lt $BEST_GAME ]]
    then
      $PSQL "UPDATE players SET best_game = $GUESS_COUNT WHERE username='$USERNAME'" > /dev/null
    fi

    break
  elif [[ $GUESS -gt $SECRET_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
  else
    echo "It's higher than that, guess again:"
  fi
done