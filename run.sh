#!/usr/bin/env bash
# One-command setup + run:  ./run.sh [device]   (default device: linux)
set -e
cd "$(dirname "$0")"

if [ ! -f .env ]; then
  cp .env.example .env
  echo "Created .env - open it, add your Supabase URL and key, then run again."
  exit 1
fi

flutter pub get
flutter run -d "${1:-linux}"
