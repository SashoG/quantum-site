# Faculty server setup — quantum.phys.uni-sofia.bg

For the faculty sysadmin. Background: `ARCHITECTURE.md` §11.3 (deploy), §12 (vhost), §13 (security).

## What runs on the server

Nothing but Apache serving static files. The site is built on GitHub (Hugo) and
published as plain files on the `deploy` branch. Every 5 minutes a cron job, as
an unprivileged site user, fetches that branch and makes the docroot an exact
copy of it (`git reset --hard` + `git clean`): new builds go live, and any file
changed or added in the docroot by anyone else is reverted or removed.

- No PHP, CGI, SSI, database or `.htaccess`; no inbound access from GitHub.
- Needs only **outbound HTTPS to github.com**.
- Disk: ≈ 220 MB docroot + ≈ 200 MB git objects, growing slowly with lecture PDFs.

## 1. Deploy user, clone, cron — `setup.sh` (as root, ~1 minute)

```sh
git clone --depth 1 https://github.com/SashoG/quantum-site.git /tmp/quantum-site
sh /tmp/quantum-site/server/setup.sh
```

Defaults, overridable as environment variables:

| Variable | Default |
|---|---|
| `SITE_USER` | `quantum` (system user, no login shell; created if missing) |
| `DOCROOT` | `/var/www/quantum` |
| `GIT_DIR` | `/srv/quantum-site.git` (outside the docroot) |
| `SCRIPT` | `/srv/scripts/server-pull.sh` (owned by root) |
| `INTERVAL` | `5` (minutes) |

e.g. `SITE_USER=quantum DOCROOT=/srv/www/quantum sh /tmp/quantum-site/server/setup.sh`.

It checks that github.com is reachable, creates the user and directories, makes a
bare clone of the `deploy` branch, installs the pull script, runs the first
deploy and writes `/etc/cron.d/quantum-site`. Running it again is safe. It does
not touch Apache. Requirements: `git`, `flock` (util-linux), cron.

## 2. Apache vhost

Use `server/quantum-vhost.conf`: set `DocumentRoot`/`<Directory>` to `DOCROOT`
and add the faculty's SSL directives. Modules: `ssl`, `headers`.

- Debian/Ubuntu: copy to `/etc/apache2/sites-available/quantum.conf`, `a2enmod headers ssl`, `a2ensite quantum`.
- RHEL/Alma/Rocky: copy to `/etc/httpd/conf.d/quantum.conf` (`mod_headers` is loaded by default).
- `apachectl configtest && apachectl graceful`.

What the vhost guarantees, whatever the server-wide configuration:

- Static only: `SetHandler None` (+ `php_admin_flag engine off` if mod_php is loaded) and a
  deny rule for script-like names in any case or position (`x.php`, `x.PHP`, `x.php.pdf`).
  Tested: with a legacy `AddHandler application/x-httpd-php .php`, a file `lecture.php.pdf`
  would otherwise run as PHP.
- `AllowOverride None`, no symlinks, no directory listings.
- UTF-8 charset header (overrides e.g. a server-wide `AddDefaultCharset windows-1251`).
- Security headers (CSP, HSTS without `includeSubDomains`, nosniff), caching,
  sandbox CSP for `/materials/`, site 404 pages per language.

## 3. Check

```sh
sh /tmp/quantum-site/server/check-server.sh https://quantum.phys.uni-sofia.bg
```

Read-only (GET requests only); prints `ok`/`FAIL` per check. Before DNS points to
the new vhost: `CURL_OPTS="--resolve quantum.phys.uni-sofia.bg:443:<server-ip>" sh …`.

Then by hand: open a PDF from a person page in Safari (iPhone/Mac) — the
`sandbox` CSP on `/materials/` is fine in Chrome; Safari is untested.

## Operations

| Task | How |
|---|---|
| What is live | `cat /srv/quantum-site.git/DEPLOYED` (commit of the `deploy` branch) |
| Publish now | `runuser -u quantum -- /srv/scripts/server-pull.sh` |
| Pause publishing | comment out the line in `/etc/cron.d/quantum-site` |
| Roll back | revert the commit on GitHub (maintainer); the next pull publishes it |
| Errors | the script is silent on success; on failure its error output goes to cron's mail (`MAILTO`, if mail is set up) or the cron log |
| Repository moved to a department organization | `runuser -u quantum -- git --git-dir=/srv/quantum-site.git remote set-url origin <new-url>` |
| Remove | delete `/etc/cron.d/quantum-site`, the vhost, `/srv/quantum-site.git`, `/srv/scripts/server-pull.sh`, the docroot, the user |

Let's Encrypt with a webroot: `/.well-known/` in the docroot is never deleted by the pull.

## If something is not allowed

- **No outbound HTTPS to github.com** (`setup.sh` stops at the first check): push
  model instead — GitHub Actions uploads the build with `rsync` over SSH to a
  restricted account (inbound SSH from GitHub's runners, a key limited to `rsync`
  into the docroot). Tell the maintainer; the workflow change is on our side.
- **No `/etc/cron.d`**: put the same line, without the user field, in the site user's
  crontab (`crontab -u quantum -e`).
