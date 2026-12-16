# Mon EDT

Une app mobile (PWA) pour consulter l'emploi du temps PROSE sans passer par l'ENT.

- `app/` : l'app (une seule page, fonctionne hors ligne, installable sur Android).
- `.github/workflows/edt.yml` : toutes les heures (6h–23h), GitHub télécharge l'iCal
  (lien stocké dans le secret `ICAL_URL`) et publie l'app + les données sur GitHub Pages.
- `maj-lien.sh` : à lancer quand le lien iCal change (ex. le 15 décembre).

## Quand le lien iCal change
1. ENT → vignette Emploi du temps → générer un nouvel abonnement iCal → copier le lien.
2. Dans l'app : Réglages → « Le lien iCal a changé ? » → suivre les 3 boutons (tout se fait depuis le téléphone).
   Ou sur PC : `./maj-lien.sh` puis coller le lien.

Si la synchro échoue (lien expiré), GitHub t'envoie un e-mail et l'app affiche un bandeau orange.

GitHub met en pause les tâches planifiées d'un dépôt resté 60 jours sans commit : faire un petit commit de temps en temps.
