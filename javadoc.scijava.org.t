NB: Additional tests for javadoc.scijava.org behavior are
in the repository https://github.com/scijava/javadoc-wrangler.

Check IP address:

  $ host javadoc.scijava.org
  javadoc.scijava.org has address 144.92.48.197

Check HTTP-to-HTTPS redirect:

  $ curl -Is http://javadoc.scijava.org/.hello | grep '^\(HTTP\|Location\)'
  HTTP/1.1 301 Moved Permanently\r (esc)
  Location: https://javadoc.scijava.org/.hello\r (esc)

Check hello access:

  $ curl -s https://javadoc.scijava.org/.hello
  javadoc.scijava.org on mainecoon

Check front page access:

  $ curl -s https://javadoc.scijava.org/ | grep '<title>'
  <title>SciJava Javadoc</title>

Check access to JDK docs, for the LTS versions:

  $ curl -s https://javadoc.scijava.org/Java8/ | grep '<title>'
  <title>Java SE 8 &amp; JDK 8 API</title>

  $ curl -s https://javadoc.scijava.org/Java11/ | grep '<title>'
  <title>Overview (Java SE 11 &amp; JDK 11 API)</title>

  $ curl -s https://javadoc.scijava.org/Java17/ | grep '<title>'
  <title>Overview (Java SE 17 &amp; JDK 17 API)</title>

  $ curl -s https://javadoc.scijava.org/Java21/ | grep '<title>'
  <title>Overview (Java SE 21 &amp; JDK 21 API)</title>

  $ curl -s https://javadoc.scijava.org/Java25/ | grep '<title>'
  <title>Overview (Java SE 25 &amp; JDK 25 API)</title>

Check site-specific redirects, including from other JDK versions to the next LTS:

  $ "$TESTDIR/check-redirects.sh" "$TESTDIR/redirects-javadoc.scijava.org.txt"
  DONE
