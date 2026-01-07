#!/bin/sh

head -n 1 ../ex02/hh_sorted.csv > hh_positions.csv


tail -n +2 ../ex02/hh_sorted.csv | while IFS= read -r line; do

  name=$(echo "$line" | awk -F',' '{print $3}' | tr -d '"')


  cleaned="-"
  case "$name" in
    *Junior* ) cleaned="Junior" ;;
  esac
  case "$name" in
    *Middle* ) [ "$cleaned" = "-" ] && cleaned="Middle" || cleaned="$cleaned/Middle" ;;
  esac
  case "$name" in
    *Senior* ) [ "$cleaned" = "-" ] && cleaned="Senior" || cleaned="$cleaned/Senior" ;;
  esac

  echo "$line" | awk -F',' -v OFS=',' -v newname="\"$cleaned\"" '{ $3=newname; print }'
done >> hh_positions.csv
