#!/bin/sh
# Faculty server deploy script (ARCHITECTURE.md §11.3).
# Runs from cron as the site's own Unix user, never as root.
#
# Installed by hand by the faculty sysadmin (site user `quantum`, bare clone of
# the `deploy` branch in /srv/quantum-site.git, this file owned by root).
# Cron (/etc/cron.d/quantum-site):  */5 * * * * quantum /srv/scripts/server-pull.sh
#
# Every run makes the docroot an exact copy of the latest `deploy` commit:
# new builds are published, and any file changed or added in the docroot by
# anyone else is reverted or removed (except /.well-known/ for ACME).
set -eu
GIT_DIR=${GIT_DIR:-/srv/quantum-site.git}       # outside docroot
WORK_TREE=${WORK_TREE:-/var/www/quantum}         # docroot
export GIT_DIR

# One run at a time (a slow fetch must not overlap the next cron run).
exec 9>"$GIT_DIR/deploy.lock"
flock -n 9 || exit 0

# A bare clone has no remote-tracking refs: fetch explicitly into origin/deploy.
# `+` because the deploy branch is force-pushed (one commit per build).
git fetch --quiet origin +refs/heads/deploy:refs/remotes/origin/deploy
new=$(git rev-parse refs/remotes/origin/deploy)

# Cheap when nothing changed (stat only, ~10 ms for the whole site).
git --work-tree="$WORK_TREE" reset --hard --quiet "$new"
git --work-tree="$WORK_TREE" clean -fdq -e /.well-known/

# Record what is live (empty file before the first run).
STATE="$GIT_DIR/DEPLOYED"
if [ "$new" != "$(cat "$STATE" 2>/dev/null || true)" ]; then
  echo "$new" > "$STATE"
fi
