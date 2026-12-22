#!/usr/bin/env bash
# PostToolUse (Edit|Write): po zmianie pliku w tests/ uruchamia pytest tylko na tym pliku.
# Przy niepowodzeniu wynik idzie do agenta przez additionalContext (stdout, JSON).
# Bez --cov: próg pokrycia dotyczy całego projektu, a nie pojedynczego pliku testowego.
# Wymaga jq i uv; bez nich hook po prostu nic nie robi.

command -v jq >/dev/null 2>&1 || exit 0
command -v uv >/dev/null 2>&1 || exit 0

file=$(jq -r '.tool_input.file_path // empty')
[[ "$file" == tests/*.py || "$file" == */tests/*.py ]] || exit 0
[[ -f "$file" ]] || exit 0

cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

if ! out=$(uv run --quiet pytest "$file" --no-cov -q 2>&1); then
  jq -n --arg msg "pytest nie przeszedł po edycji ${file##*/}. Popraw test albo kod, który testuje:
$(tail -80 <<<"$out")" \
    '{hookSpecificOutput: {hookEventName: "PostToolUse", additionalContext: $msg}}'
fi

exit 0
