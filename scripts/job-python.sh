#!/usr/bin/env bash
# Python (in WSL) with the packages the supplied simulator and checks need. Runs in the current folder; use relative paths.
#   bash job/python.sh script.py [arguments]
export MSYS_NO_PATHCONV=1
exec wsl.exe -d Ubuntu-24.04 -- /home/cliente/band/starfield-buildathon-2026/.venv/bin/python "$@"
