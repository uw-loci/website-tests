Check IP address:

  $ host maven.scijava.org
  maven.scijava.org has address 144.92.48.196

Check HTTP-to-HTTPS redirect:

  $ curl -Is http://maven.scijava.org/.hello | grep '^\(HTTP\|Location\)'
  HTTP/1.1 301 Moved Permanently\r (esc)
  Location: https://maven.scijava.org/.hello\r (esc)

Check hello access:

  $ curl -s https://maven.scijava.org/.hello
  maven.scijava.org on mainecoon

Check front page access:

  $ curl -s https://maven.scijava.org | grep '<title>' | xargs
  <title>Sonatype Nexus Repository</title>
