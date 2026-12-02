#!/bin/bash
# site to check
URL="https://this-site-does-not-exist-12345.com"

# ask the site for its HTTP code (-s silent, -o hide page)
CODE=$(curl -s -o /dev/null -w "%{http_code}" $URL)

# 200 = alive, anything else = problem
if [ "$CODE" == "200" ]; then
  echo "UP (HTTP $CODE)"
else
  echo "DOWN or ERROR (HTTP $CODE)"
  exit 1
fi
