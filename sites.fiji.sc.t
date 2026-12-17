Check IP address:

  $ host sites.fiji.sc
  sites.fiji.sc has address 144.92.48.186

Check HTTP-to-HTTPS redirect:

  $ curl -Is http://sites.fiji.sc/.hello | grep '^\(HTTP\|Location\)'
  HTTP/1.1 301 Moved Permanently\r (esc)
  Location: https://sites.fiji.sc/.hello\r (esc)

  $ curl -Is -A Java http://sites.fiji.sc/.hello | grep '^\(HTTP\|Location\)'
  HTTP/1.1 301 Moved Permanently\r (esc)
  Location: https://sites.fiji.sc/.hello\r (esc)

Check hello access:

  $ curl -s https://sites.fiji.sc/.hello
  sites.fiji.sc on balinese

Check top-level directory index:

  $ curl -s https://sites.fiji.sc/ | grep '<a href' | sed 's/.*<a href="\([^"]*\)">.*/\1/' | grep '^\(Java-8\|Fiji-Legacy\|TensorFlow\|Bio-Formats\)' | LC_COLLATE=C sort
  Bio-Formats-5/
  Bio-Formats/
  Fiji-Legacy/
  Java-8/
  TensorFlow/

Check that there are enough update sites:

  $ numSites=$(curl -s https://sites.fiji.sc/ | grep '<a href' | sed 's/.*<a href="\([^"]*\)">.*/\1/' | wc -l)
  $ test "$numSites" -gt 450 && echo GOOD || echo "$numSites"
  GOOD

Check public rsync access:

  $ rsync sites.fiji.sc:: | grep sites.fiji.sc | xargs
  sites.fiji.sc Fiji update sites
