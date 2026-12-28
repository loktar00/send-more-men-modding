#!/bin/sh
# Puts the pages together into llms.txt. Run it after every change to them.
cat README.md HOOKS.md CHANGES.md > llms.txt
