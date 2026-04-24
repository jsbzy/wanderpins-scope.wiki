#!/bin/bash
# Push wiki seed content after you've created the first page on GitHub.
#
# Steps for Jeff:
# 1. Go to https://github.com/jsbzy/wanderpins-scope/wiki
# 2. Click "Create the first page" — any title, any content, save.
# 3. Run this script: bash /tmp/wp-wiki-init/PUSH_AFTER_INIT.sh
#
# It clones the now-real wiki repo, overwrites with our seed content, and pushes.

set -e

cd /tmp/wp-wiki-init

# Fetch the wiki repo (now that it exists)
git fetch origin master 2>/dev/null || git fetch origin main

# Get onto the remote branch
REMOTE_BRANCH=$(git ls-remote --heads origin | head -1 | awk '{print $2}' | sed 's|refs/heads/||')
echo "Remote branch: $REMOTE_BRANCH"

git checkout -B "$REMOTE_BRANCH"
git reset --hard "origin/$REMOTE_BRANCH"

# Copy our seed files over the top
cp /tmp/wp-wiki-init/*.md ./

# Commit and push
git add .
git -c user.email=jeff@bzydigital.com -c user.name="Jeff Bzy" commit -m "Seed wiki skeleton"
git push origin "$REMOTE_BRANCH"

echo ""
echo "Done. Wiki seeded at https://github.com/jsbzy/wanderpins-scope/wiki"
