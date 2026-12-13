#!/bin/bash
# Rejoue un entretien complet : chaque ligne du fichier de réponses est un message du client.
# Les réponses sont fixes, donc le dialogue n'est pas noté : c'est à relire à l'œil.
# Usage : tests/rejouer-entretien.sh [reponses.txt] [dossier-de-sortie]
# Attention : lance plusieurs appels à Claude Code sur ton propre compte.
set -euo pipefail
racine="$(cd "$(dirname "$0")/.." && pwd)"
reponses="$(cd "$(dirname "${1:-$racine/tests/electricien.txt}")" && pwd)/$(basename "${1:-electricien.txt}")"
sortie="${2:-$(mktemp -d)}"
mkdir -p "$sortie"; cd "$sortie"
id="$(uuidgen | tr 'A-Z' 'a-z')"; n=0
while IFS= read -r message || [ -n "$message" ]; do
  n=$((n+1))
  if [ "$n" = 1 ]; then session=(--session-id "$id"); message="/mon-logiciel:mon-logiciel $message"
  else session=(--resume "$id"); fi
  printf '\n##### CLIENT %s : %s\n##### SKILL :\n' "$n" "$message"
  claude -p "${session[@]}" --plugin-dir "$racine" --add-dir "$racine/mon-logiciel" --model "${MODELE:-sonnet}" \
    --allowedTools "Skill Read Write Edit Glob Grep" --disallowedTools "Bash AskUserQuestion" \
    -- "$message" </dev/null
done < "$reponses" | tee entretien.log
echo "Fichiers produits dans : $sortie"
