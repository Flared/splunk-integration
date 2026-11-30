#!/bin/bash

################################################################################
# Publishes a GitHub release for the tip of origin/main.
#
# The release tag is the app version: publishing the release triggers
# .github/workflows/publish.yml, which packages the tag with that version stamped
# into app.conf, verifies it and ships it to Splunkbase. Nothing is committed.
#
# Override the computed version with:  VERSION=2.0.0 ./scripts/release.sh
################################################################################

set -e   # Stop script on errors

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
REPO_DIR="$( cd "$SCRIPT_DIR/.." >/dev/null 2>&1 && pwd )"
ACTIONS_URL="https://github.com/Flared/splunk-integration/actions/workflows/publish.yml"

cd "$REPO_DIR"

if ! command -v gh >/dev/null 2>&1; then
    echo "The GitHub CLI (gh) is required: https://cli.github.com"
    exit 1
fi

# The release ships origin/main, whatever the local branch or working tree holds.
git fetch --quiet --tags origin main
TARGET_SHA=$(git rev-parse origin/main)
LATEST_TAG=$(git tag --list 'v*' --sort=-v:refname | head -1)

# ─── DETERMINE VERSION ───────────────────────────────────────────────────────
if [ -n "${VERSION:-}" ]; then
    NEXT_VERSION="$VERSION"
elif [ -n "$LATEST_TAG" ]; then
    IFS=. read -r MAJOR MINOR PATCH <<< "${LATEST_TAG#v}"
    NEXT_VERSION="$MAJOR.$MINOR.$((PATCH + 1))"
else
    echo "No release tags yet. Pass the first version explicitly: make release VERSION=1.0.0"
    exit 1
fi

if ! [[ "$NEXT_VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "Invalid version '$NEXT_VERSION'. Expected X.Y.Z (e.g. 2.0.0)."
    exit 1
fi

TAG="v$NEXT_VERSION"

if git rev-parse -q --verify "refs/tags/$TAG" >/dev/null; then
    echo "Tag $TAG already exists."
    exit 1
fi

if [ -n "$LATEST_TAG" ] && [ "$(git rev-parse "$LATEST_TAG^{commit}")" = "$TARGET_SHA" ]; then
    echo "Nothing to release: origin/main is already released as $LATEST_TAG."
    exit 1
fi
# ─────────────────────────────────────────────────────────────────────────────

# ─── CONFIRM ─────────────────────────────────────────────────────────────────
echo "Previous release : ${LATEST_TAG:-none}"
echo "Next release     : $TAG"
echo "Target           : origin/main @ $(git rev-parse --short "$TARGET_SHA")"
echo ""
echo "Commits going out:"
git --no-pager log --oneline ${LATEST_TAG:+"$LATEST_TAG.."}"$TARGET_SHA"
echo ""
# `|| REPLY=""` so EOF (non-interactive shell) aborts cleanly instead of tripping set -e.
read -r -p "Publish $TAG? This uploads the app to Splunkbase. [y/N] " REPLY || REPLY=""
if [ "$REPLY" != "y" ] && [ "$REPLY" != "Y" ]; then
    echo "Aborted. Nothing changed."
    exit 0
fi
# ─────────────────────────────────────────────────────────────────────────────

# Pinned to the commit shown above, in case main moves in the meantime.
gh release create "$TAG" --target "$TARGET_SHA" --title "$TAG" --generate-notes

echo "----------------------------------------------------------------"
echo "Released $TAG. The publish workflow is now shipping it to Splunkbase:"
echo "$ACTIONS_URL"
echo "----------------------------------------------------------------"
