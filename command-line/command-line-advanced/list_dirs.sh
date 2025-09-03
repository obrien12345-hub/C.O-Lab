
{
  echo "=== $(date) ==="
  pwd
  
  tree -a -I .git
  echo
} >> advanced-log.txt
echo "Wrote directory listing to advanced-log.txt"
