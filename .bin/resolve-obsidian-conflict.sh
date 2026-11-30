#!/usr/bin/env bash

set -Eeuo pipefail

readonly SOURCE_DIR="/home/rahmat/Documents/vault"
readonly CONFLICT_DIR="/home/rahmat/.cache/conflicts-with"

main() {
  if [[ ! -d "$SOURCE_DIR" ]]; then
    printf 'Error: source directory does not exist: %s\n' "$SOURCE_DIR" >&2
    exit 1
  fi

  mkdir -p "$CONFLICT_DIR"

  local count=0
  local conflict_file
  local relative_path
  local clean_name
  local target_path

  while IFS= read -r -d '' conflict_file; do
    relative_path="${conflict_file#"$SOURCE_DIR"/}"

    clean_name="$(
      sed -E 's/\.sync-conflict-[0-9]{8}-[0-9]{6}(-[A-Za-z0-9]+)?$//' \
        <<<"$relative_path"
    )"

    target_path="$CONFLICT_DIR/$clean_name"

    mkdir -p "$(dirname "$target_path")"
    cp -p -- "$conflict_file" "$target_path"

    printf 'Copied: %s\n' "$relative_path"
    ((count += 1))
  done < <(
    find "$SOURCE_DIR" -type f -name '*.sync-conflict-*' -print0
  )

  printf '\nProcessed %d conflict file(s).\n' "$count"

  if ((count == 0)); then
    printf 'No Syncthing conflicts found.\n'
    exit 0
  fi

  printf 'Opening Meld...\n'
  meld "$SOURCE_DIR" "$CONFLICT_DIR"
}

main "$@"
