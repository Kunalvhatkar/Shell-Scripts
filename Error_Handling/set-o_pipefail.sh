#!/bin/bash
set -e
set -o pipefail

cat hello.txt | grep hello

echo "started"
