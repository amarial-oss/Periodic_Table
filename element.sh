#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align"

if [[ -z $1 ]]; then
  echo "Please provide an element as an argument."
  exit
fi

ELEMENT=$($PSQL -F '|' -c "
SELECT
  elements.atomic_number,
  elements.name,
  elements.symbol,
  types.type,
  properties.atomic_mass,
  properties.melting_point_celsius,
  properties.boiling_point_celsius
FROM elements
INNER JOIN properties
  ON elements.atomic_number = properties.atomic_number
INNER JOIN types
  ON properties.type_id = types.type_id
WHERE
  elements.atomic_number::TEXT = '$1'
  OR elements.symbol = '$1'
  OR elements.name = '$1';
")

if [[ -z $ELEMENT ]]; then
  echo "I could not find that element in the database."
  exit
fi

IFS='|' read -r ATOMIC_NUMBER NAME SYMBOL TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT <<< "$ELEMENT"

echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."




