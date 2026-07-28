#!/bin/bash

url="${1:-$(wl-paste -n 2>/dev/null)}"

if [[ "$url" =~ ^https?://(www\.)?(youtube\.com|youtu\.be)/ ]]; then
  mpv "$url" >/dev/null 2>&1 &
fi
