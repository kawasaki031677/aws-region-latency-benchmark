#!/bin/bash

URL="$1"

if [ -z "$URL" ]; then
  echo "Usage: $0 <URL>"
  exit 1
fi

for i in {1..20}; do
  curl -o /dev/null -s -w "%{time_starttransfer}\n" "$URL"
done | awk '{
  val = $1 * 1000
  print val " ms"
  sum += val
  if (NR==1 || val < min) min = val
  if (NR==1 || val > max) max = val
}
END {
  print "avg:", sum/NR, "ms"
  print "min:", min, "ms"
  print "max:", max, "ms"
}'