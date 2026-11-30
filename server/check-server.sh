#!/bin/sh
# Read-only smoke test of the live server configuration (ARCHITECTURE.md §12).
# Usage: sh server/check-server.sh [https://quantum.phys.uni-sofia.bg]
# Needs curl. Sends only GET/HEAD requests; changes nothing on the server.
# Extra curl options (e.g. -k for a test certificate) via CURL_OPTS.
set -uf   # -f: CURL_OPTS is word-split, never glob-expanded
BASE=${1:-https://quantum.phys.uni-sofia.bg}
BASE=${BASE%/}
fail=0

hdrs() { curl -s $CURL_OPTS -o /dev/null -D - "$BASE$1" | tr -d '\r'; }
status() { curl -s $CURL_OPTS -o /dev/null -w '%{http_code}' "$BASE$1"; }
ok() { printf 'ok    %s\n' "$1"; }
bad() { printf 'FAIL  %s\n' "$1"; fail=1; }
expect_status() { s=$(status "$1"); [ "$s" = "$2" ] && ok "$1 -> $s" || bad "$1 -> $s (expected $2)"; }
expect_header() { hdrs "$1" | grep -qiE "^$2" && ok "$1 has $2" || bad "$1 lacks $2"; }
CURL_OPTS=${CURL_OPTS:-}

# Pages, language, charset
expect_status / 200
expect_status /en/ 200
expect_header / 'content-type: text/html; charset=utf-8'
expect_header / 'content-security-policy: default-src .self.'
expect_header / 'x-content-type-options: nosniff'
expect_header / 'x-frame-options: DENY'
expect_header / 'strict-transport-security: max-age='
expect_header / 'cache-control: no-cache'

# Fingerprinted CSS: long cache, UTF-8
css=$(curl -s $CURL_OPTS "$BASE/" | grep -oE '/css/[^" >]+\.css' | head -n 1)
[ -n "$css" ] && expect_header "$css" 'cache-control: public, max-age=31536000, immutable' || bad "no stylesheet link on /"
[ -n "$css" ] && expect_header "$css" 'content-type: text/css; charset=utf-8'

# Error pages
expect_status /no-such-page/ 404
curl -s $CURL_OPTS "$BASE/no-such-page/" | grep -q 'lang=bg' && ok "/no-such-page/ -> site 404 page (BG)" || bad "/no-such-page/ -> not the site 404 page"
curl -s $CURL_OPTS "$BASE/en/no-such-page/" | grep -q 'lang=en' && ok "/en/no-such-page/ -> site 404 page (EN)" || bad "/en/no-such-page/ -> not the EN 404 page"

# No server-side execution, no listings (the files need not exist: names are denied)
for p in /x.php /x.PHP /materials/x.php.pdf /x.phtml /x.cgi /x.sh /x.shtml; do expect_status "$p" 403; done
expect_status /materials/ 403

# Materials: sandboxed, PDFs cacheable for a day
pdf=$(curl -s $CURL_OPTS "$BASE/people/s-saltiel/" | grep -oE '/materials/[^" >]+\.pdf' | head -n 1)
if [ -n "$pdf" ]; then
  expect_header "$pdf" 'content-security-policy: sandbox'
  expect_header "$pdf" 'cache-control: public, max-age=86400'
  expect_header "$pdf" 'content-type: application/pdf'
else
  bad "no PDF link found on /people/s-saltiel/"
fi

# HTTP -> HTTPS
http=$(printf '%s' "$BASE" | sed 's#^https://#http://#')
loc=$(curl -s $CURL_OPTS -o /dev/null -w '%{http_code} %{redirect_url}' "$http/courses/")
case "$loc" in "301 https://"*) ok "http redirects to https";; *) bad "http -> $loc";; esac

[ "$fail" -eq 0 ] && echo "All checks passed." || echo "Some checks FAILED."
exit "$fail"
