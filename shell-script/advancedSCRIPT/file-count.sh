#!/bin/bash
echo "Counting files by type..."
for ext in $(ls *.* | sed 's/.*\.//' | sort | uniq); do
  count=$(ls *.$ext 2>/dev/null | wc -l)
  echo "$ext: $count" >> file-count.log
done
echo "Results saved to file-count.log"
