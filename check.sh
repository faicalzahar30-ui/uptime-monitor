#!/bin/bash
# site to check
URL="https://reqres.in/api/users/2"

# ask the site for its HTTP code (-s silent, -o hide page)
CODE=$(curl -s -o /dev/null -w "%{http_code}" $URL)

# 200 = alive, anything else = problem
if [ "$CODE" == "200" ]; then
  echo "UP (HTTP $CODE)"
else
  echo "DOWN or ERROR (HTTP $CODE)"
  exit 1
fi
