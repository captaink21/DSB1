#!/bin/sh
QUERY=$(echo "$1" | sed 's/ /%20/g')
curl -s "https://api.hh.ru/vacancies?text=$QUERY&per_page=20&page=0" | jq '.' > hh.json
