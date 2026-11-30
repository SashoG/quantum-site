#!/bin/sh
# One-time setup of the pull deploy on the faculty server (ARCHITECTURE.md §11.3).
# Run as root from a checkout of the repository:
#
#   git clone --depth 1 https://github.com/SashoG/quantum-site.git /tmp/quantum-site
#   sh /tmp/quantum-site/server/setup.sh
#
# Override the defaults with environment variables, e.g.
#   SITE_USER=quantum DOCROOT=/var/www/quantum sh .../setup.sh
#
# Does: creates the site user (if missing), the bare clone outside the docroot,
# installs server-pull.sh (root-owned, so the site user cannot change it),
# runs the first deploy, adds /etc/cron.d/quantum-site. Safe to run again.
# Does NOT touch Apache: the vhost is in server/quantum-vhost.conf (see server/README.md).
set -eu

SITE_USER=${SITE_USER:-quantum}
DOCROOT=${DOCROOT:-/var/www/quantum}
GIT_DIR=${GIT_DIR:-/srv/quantum-site.git}
SCRIPT=${SCRIPT:-/srv/scripts/server-pull.sh}
REPO=${REPO:-https://github.com/SashoG/quantum-site.git}
INTERVAL=${INTERVAL:-5}        # minutes between pulls
HERE=$(cd "$(dirname "$0")" && pwd)

say() { printf '==> %s\n' "$*"; }
die() { printf 'ERROR: %s\n' "$*" >&2; exit 1; }

[ "$(id -u)" -eq 0 ] || die "run as root (it creates a user and a cron entry)"
for c in git flock; do command -v "$c" >/dev/null || die "'$c' is not installed"; done
[ -d /etc/cron.d ] || die "/etc/cron.d not found (is cron installed?)"
[ -f "$HERE/server-pull.sh" ] || die "server-pull.sh not found next to setup.sh"

say "Checking outbound HTTPS to GitHub"
git ls-remote --exit-code "$REPO" refs/heads/deploy >/dev/null \
  || die "cannot reach $REPO (outbound HTTPS blocked?) -> see 'Push model' in server/README.md"

if ! id "$SITE_USER" >/dev/null 2>&1; then
  say "Creating system user $SITE_USER"
  nologin=$(command -v nologin || echo /usr/sbin/nologin)
  useradd --system --user-group --home-dir "$GIT_DIR" --no-create-home --shell "$nologin" "$SITE_USER"
fi
GROUP=$(id -gn "$SITE_USER")

say "Directories: $GIT_DIR, $DOCROOT (owner $SITE_USER)"
install -d -m 755 -o "$SITE_USER" -g "$GROUP" "$DOCROOT"
install -d -m 755 "$(dirname "$GIT_DIR")" "$(dirname "$SCRIPT")"

if [ ! -f "$GIT_DIR/HEAD" ]; then
  say "Cloning the deploy branch (bare) into $GIT_DIR"
  install -d -m 755 -o "$SITE_USER" -g "$GROUP" "$GIT_DIR"
  runuser -u "$SITE_USER" -- git clone --quiet --bare --single-branch --branch deploy "$REPO" "$GIT_DIR"
fi
runuser -u "$SITE_USER" -- git --git-dir="$GIT_DIR" config core.symlinks false

say "Installing $SCRIPT"
sed -e "s#^GIT_DIR=.*#GIT_DIR=\${GIT_DIR:-$GIT_DIR}       \# outside docroot#" \
    -e "s#^WORK_TREE=.*#WORK_TREE=\${WORK_TREE:-$DOCROOT}         \# docroot#" \
    "$HERE/server-pull.sh" > "$SCRIPT.new"
chmod 755 "$SCRIPT.new"; chown root:root "$SCRIPT.new"; mv "$SCRIPT.new" "$SCRIPT"

say "First deploy (as $SITE_USER)"
(cd / && runuser -u "$SITE_USER" -- "$SCRIPT")
printf '    live commit: %s\n' "$(cat "$GIT_DIR/DEPLOYED")"

say "Cron: /etc/cron.d/quantum-site (every $INTERVAL min)"
cat > /etc/cron.d/quantum-site <<CRON
# quantum.phys.uni-sofia.bg: publish the latest build (server/README.md). Quiet on success.
*/$INTERVAL * * * * $SITE_USER $SCRIPT
CRON
chmod 644 /etc/cron.d/quantum-site

say "Done. Next: Apache vhost from server/quantum-vhost.conf (DocumentRoot $DOCROOT),"
say "then: sh $HERE/check-server.sh https://quantum.phys.uni-sofia.bg"
