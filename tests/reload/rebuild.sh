#!/bin/sh
# Copied into the scaffolded project: make describe's text start with $1, then rebuild the library.
set -e
sed -i "s/(\"[a-z0-9 ]*at\" &/(\"$1 at\" \&/" src/reload_check-mover.adb
grep -q "(\"$1 at\" &" src/reload_check-mover.adb
gprbuild -q -P reload_check.gpr
