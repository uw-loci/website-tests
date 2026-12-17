#!/bin/sh

# Runs all tests, even after one fails.
# The exit code is non-zero if any test failed.
#
# Note: Several servers use mod_evasive, which answers 403 for two minutes
# after too many requests for the same path, such as /.hello, even across
# different domains. Its count resets only once the path has been left alone
# for a minute, so pause that long after every few tests. From a network the
# servers exempt, skip the pauses with: PAUSE=0 ./run.sh

pause=${PAUSE:-65}
batch=4

cd "$(dirname "$0")" || exit 1
failed=
count=0
for t in *.t
do
  if [ "$count" -eq "$batch" ]
  then
    sleep "$pause"
    count=0
  fi
  count=$((count+1))
  echo
  echo "[$t]"
  prysk "$t" || failed="$failed $t"
  sleep 0.5
done

echo
if [ "$failed" ]
then
  echo "Failed tests:"
  printf '  %s\n' $failed
  exit 1
fi
echo "All tests passed."
