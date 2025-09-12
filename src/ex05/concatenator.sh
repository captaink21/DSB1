#!/bin/sh

OUTPUT=all_positions.csv

head -n 1 $(ls *.csv | sort | head -n 1) > "$OUTPUT"

for file in $(ls *.csv | sort); do
  tail -n +2 "$file" >> "$OUTPUT"
done
