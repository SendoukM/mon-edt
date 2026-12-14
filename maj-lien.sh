#!/usr/bin/env bash
# Met à jour le lien iCal PROSE utilisé par l'app, puis relance la synchro.
set -euo pipefail
cd "$(dirname "$0")"
echo "Colle le nouveau lien iCal (ENT → Emploi du temps → abonnement), puis Entrée :"
read -r URL
case "$URL" in
  https://proseconsult.umontpellier.fr/*) ;;
  *) echo "Ça ne ressemble pas à un lien PROSE. Abandon."; exit 1 ;;
esac
printf '%s' "$URL" | gh secret set ICAL_URL
gh workflow run edt.yml
echo "✅ Lien mis à jour. L'app sera à jour dans 1–2 minutes."
