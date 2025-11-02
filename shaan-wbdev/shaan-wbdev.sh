#!/bin/sh
# Ensure standard bin/sbin dirs are present once, without reordering user's existing PATH aggressively.

ensure_path_dir() {
  case ":$PATH:" in
    *:"$1":*) ;;
    *) PATH="$PATH:$1" ;;
  esac
}

# Common baseline for Alpine systems
ensure_path_dir "/usr/local/sbin"
ensure_path_dir "/usr/local/bin"
ensure_path_dir "/usr/sbin"
ensure_path_dir "/usr/bin"
ensure_path_dir "/sbin"
ensure_path_dir "/bin"

export PATH


