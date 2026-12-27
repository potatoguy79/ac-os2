#!/bin/bash
# The USB part needs root, so it asks for your password.
S="$(cd "$(dirname "$0")" && pwd)/files/install.sh"
[ "$(id -u)" = 0 ] && exec bash "$S"
echo "This needs your computer's password to use USB. You won't see it as you type."; exec sudo bash "$S"
