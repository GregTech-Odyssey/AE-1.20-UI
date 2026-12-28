#!/bin/bash
set -euo pipefail
cd -- "$(dirname -- "$0")"

bash backup.sh
bash replace.sh
bash clean.sh
