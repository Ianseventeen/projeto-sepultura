#!/usr/bin/env bash
# Runs the event's official harness (installed in WSL) on a result repository, one run at a time.
#   bash official-check.sh <track> <repository folder> <stage> [extra harness options, e.g. --mode isolated]
set -u
[ $# -ge 3 ] || { echo "usage: official-check.sh <track> <repository folder> <stage> [harness options]"; exit 2; }
track=$1 repo=$2 stage=$3; shift 3
[ -d "$repo/stage-$stage" ] || { echo "no stage-$stage folder in $repo"; exit 2; }
export MSYS_NO_PATHCONV=1
win=$(cd "$repo" && pwd -W 2>/dev/null || pwd)
drive=$(printf %s "${win%%:*}" | tr 'A-Z' 'a-z')
lin="/mnt/$drive${win#*:}"
out="run-$track-$stage-$(date +%m%d-%H%M%S)-$$"
echo "harness: track $track, stage $stage, repository $lin, log ~/band/band-work/checks/$out"
wsl.exe -d Ubuntu-24.04 -- bash -s -- "$track" "$lin" "$stage" "$out" "$@" <<'END'
cd ~/band/starfield-buildathon-2026 || exit 2
mkdir -p ~/band/band-work/checks
exec 9>/tmp/official-check.lock
flock -n 9 || { echo "another check is running, waiting for it to end"; flock -w 1500 9 || { echo "gave up waiting"; exit 3; }; }
track=$1 lin=$2 stage=$3 out=$4; shift 4
.venv/bin/python -m harness run --track "$track" --repo "$lin" --stage "$stage" --out ~/band/band-work/checks/"$out" "$@" </dev/null
END
