#!/bin/bash
# Revise the release notes of a version that has already been released.
#
# Usage: ./update_release_notes.sh [--dry-run] <notes-file> <beta|stable> <version>
#   e.g. ./update_release_notes.sh /tmp/notes.txt beta 3.7.11beta2
#
# With --dry-run (or -n) nothing is written: it shows a diff of each file it
# would change and lists the steps it would take on the server.
#
# The notes file holds the notes (the same text as docs/notes-<version>.txt in
# the iTerm2 repo). If it is a whole changelog, the signature block at the end
# is trimmed off and the existing signature is kept.
#
# It:
#   1. Rewrites downloads/<track>/iTerm2-<version>.changelog with the new notes,
#      keeping the "You can use the following to verify..." line and the PGP
#      signature after it byte for byte.
#   2. If <version> is the one the appcast currently offers, copies the notes to
#      source/appcasts/testing_changes3.txt (beta) or full_changes.txt (stable).
#   3. On the web server (where ~/iterm2.com/downloads/<track> holds the zip),
#      copies the changelog (and the appcast notes, if updated) into
#      ~/iterm2.com and regenerates ~/iterm2.com/downloads.html.
#
# Steps 1 and 2 change files in this repo; commit them yourself. Cloudflare may
# keep serving the old changelog, downloads.html, or appcast notes until those
# URLs are purged.

set -euo pipefail

die() { echo "Error: $*" >&2; exit 1; }

# Show what replacing $2 with $1 would change.
show_diff() {
    echo "--- Changes to $2:"
    diff -u "$2" "$1" | tail -n +3 || true
    echo "---"
}

DRY_RUN=0
if [ "${1:-}" = "--dry-run" ] || [ "${1:-}" = "-n" ]; then
    DRY_RUN=1
    shift
fi

[ $# -eq 3 ] || die "Usage: $0 [--dry-run] <notes-file> <beta|stable> <version>"

NOTES="$1"
TRACK="$2"
VERSION="$3"

# Resolve the notes path before changing directory so a relative path works.
NOTES="$(cd "$(dirname "$NOTES")" && pwd)/$(basename "$NOTES")"

cd "$(dirname "$0")"
REPO_DIR="$(pwd)"

case "$TRACK" in
    beta)
        APPCAST="source/appcasts/testing3_modern.xml"
        APPCAST_NOTES="source/appcasts/testing_changes3.txt"
        ;;
    stable)
        APPCAST="source/appcasts/final_modern.xml"
        APPCAST_NOTES="source/appcasts/full_changes.txt"
        ;;
    *)
        die "Track must be beta or stable, not \"$TRACK\""
        ;;
esac

[ -f "$NOTES" ] || die "Notes file $NOTES not found"
[ -s "$NOTES" ] || die "Notes file $NOTES is empty"

# Catch a mismatched version or a pasted-in signature before touching anything.
FIRST_LINE="$(head -1 "$NOTES")"
case "$FIRST_LINE" in
    "Version $VERSION "*) ;;
    *) die "$NOTES should start with \"Version $VERSION \" but starts with \"$FIRST_LINE\"" ;;
esac
if grep -q -e "^-----BEGIN PGP" -e "^You can use the following to verify" "$NOTES"; then
    echo "$NOTES includes a signature block; ignoring it and everything after it."
fi

NAME="$(echo "$VERSION" | tr . _)"
CHANGELOG="downloads/$TRACK/iTerm2-$NAME.changelog"
[ -f "$CHANGELOG" ] || die "$CHANGELOG not found"

WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

# Find where the signature part of the changelog starts: the "You can use the
# following to verify" line, or failing that the PGP header.
TAIL_START="$(grep -n -m1 "^You can use the following to verify" "$CHANGELOG" | cut -d: -f1 || true)"
if [ -z "$TAIL_START" ]; then
    TAIL_START="$(grep -n -m1 "^-----BEGIN PGP SIGNED MESSAGE-----" "$CHANGELOG" | cut -d: -f1 || true)"
fi

# Notes up to any signature block, with trailing blank lines removed, ending in
# exactly one newline.
awk '/^You can use the following to verify/ || /^-----BEGIN PGP/ { exit }
     { lines[NR] = $0 }
     END { n = NR; while (n > 0 && lines[n] ~ /^[ \t\r]*$/) n--; for (i = 1; i <= n; i++) print lines[i] }' \
    "$NOTES" > "$WORK_DIR/notes"

if [ -n "$TAIL_START" ]; then
    tail -n +"$TAIL_START" "$CHANGELOG" > "$WORK_DIR/signature"
    {
        cat "$WORK_DIR/notes"
        echo ""
        cat "$WORK_DIR/signature"
    } > "$WORK_DIR/changelog"

    # Make sure the signature survived exactly.
    NEW_TAIL_START=$(( $(wc -l < "$WORK_DIR/notes") + 2 ))
    tail -n +"$NEW_TAIL_START" "$WORK_DIR/changelog" | cmp -s - "$WORK_DIR/signature" \
        || die "Signature block would change; not writing $CHANGELOG"
else
    echo "Warning: $CHANGELOG has no signature block; replacing it with the notes alone." >&2
    cp "$WORK_DIR/notes" "$WORK_DIR/changelog"
fi

if cmp -s "$WORK_DIR/changelog" "$CHANGELOG"; then
    echo "$CHANGELOG is already up to date."
else
    if [ $DRY_RUN -eq 1 ]; then
        echo "Would update $CHANGELOG"
        show_diff "$WORK_DIR/changelog" "$CHANGELOG"
    else
        # Overwrite in place so the file keeps its permissions.
        cat "$WORK_DIR/changelog" > "$CHANGELOG"
        echo "Updated $CHANGELOG"
    fi
fi

# Is this the version the appcast offers? The newest item is the last one.
CURRENT="$(grep -o 'sparkle:version="[^"]*"' "$APPCAST" | tail -1 | sed -e 's/^sparkle:version="//' -e 's/"$//')"
UPDATED_APPCAST_NOTES=0
if [ "$CURRENT" = "$VERSION" ]; then
    if cmp -s "$WORK_DIR/notes" "$APPCAST_NOTES"; then
        echo "$APPCAST_NOTES is already up to date."
    else
        if [ $DRY_RUN -eq 1 ]; then
            echo "Would update $APPCAST_NOTES"
            show_diff "$WORK_DIR/notes" "$APPCAST_NOTES"
        else
            cp "$WORK_DIR/notes" "$APPCAST_NOTES"
            echo "Updated $APPCAST_NOTES"
        fi
    fi
    UPDATED_APPCAST_NOTES=1
else
    echo "$VERSION is not the current $TRACK version ($CURRENT); leaving $APPCAST_NOTES alone."
fi

# The rest only works on the web server, where the zips live in ~/iterm2.com.
LIVE_DIR="$HOME/iterm2.com"
if [ ! -f "$LIVE_DIR/downloads/$TRACK/iTerm2-$NAME.zip" ]; then
    echo ""
    echo "$LIVE_DIR/downloads/$TRACK/iTerm2-$NAME.zip not found, so this isn't the web server."
    echo "Skipping the copy to $LIVE_DIR and the downloads.html rebuild. Commit and push,"
    echo "then run this again on the server after pulling."
    [ $DRY_RUN -eq 1 ] && echo "" && echo "Dry run: nothing was changed."
    exit 0
fi

if [ $DRY_RUN -eq 1 ]; then
    LIVE_CHANGELOG="$LIVE_DIR/downloads/$TRACK/iTerm2-$NAME.changelog"
    echo ""
    echo "On the server it would:"
    if [ -f "$LIVE_CHANGELOG" ] && cmp -s "$WORK_DIR/changelog" "$LIVE_CHANGELOG"; then
        echo "  - copy $CHANGELOG to $LIVE_DIR/downloads/$TRACK/ (already identical)"
    else
        echo "  - copy $CHANGELOG to $LIVE_DIR/downloads/$TRACK/"
    fi
    if [ $UPDATED_APPCAST_NOTES -eq 1 ]; then
        echo "  - copy $APPCAST_NOTES to $LIVE_DIR/appcasts/"
    fi
    echo "  - run ./generate_downloads.py > source/downloads.md"
    echo "  - build the site with Jekyll into a temporary directory"
    echo "  - copy the built downloads.html to $LIVE_DIR/downloads.html"
    if [ -f "$LIVE_CHANGELOG" ] && ! cmp -s "$WORK_DIR/changelog" "$LIVE_CHANGELOG"; then
        echo ""
        show_diff "$WORK_DIR/changelog" "$LIVE_CHANGELOG"
    fi
    echo ""
    echo "Dry run: nothing was changed."
    exit 0
fi

cp -v "$CHANGELOG" "$LIVE_DIR/downloads/$TRACK/"
if [ $UPDATED_APPCAST_NOTES -eq 1 ]; then
    cp -v "$APPCAST_NOTES" "$LIVE_DIR/appcasts/"
fi

# Regenerate downloads.html. generate_downloads.py reads the changelogs from
# ~/iterm2.com/downloads, so it must run after the copy above. Build the whole
# site into a scratch directory and take only downloads.html from it.
echo "Regenerating downloads.html..."
export GEM_HOME="$HOME/.gems2"
./generate_downloads.py > source/downloads.md
STAGE="$WORK_DIR/stage"
"$GEM_HOME/bin/bundle" exec jekyll build -d "$STAGE" > "$WORK_DIR/jekyll.log" 2>&1 \
    || { cat "$WORK_DIR/jekyll.log" >&2; die "Jekyll build failed"; }
[ -s "$STAGE/downloads.html" ] || die "Jekyll did not produce downloads.html"
cp -v "$STAGE/downloads.html" "$LIVE_DIR/downloads.html"

echo ""
echo "Done. Purge these from Cloudflare if they're cached:"
echo "  https://iterm2.com/downloads/$TRACK/iTerm2-$NAME.changelog"
echo "  https://iterm2.com/downloads.html"
if [ $UPDATED_APPCAST_NOTES -eq 1 ]; then
    echo "  https://iterm2.com/appcasts/$(basename "$APPCAST_NOTES")"
fi
