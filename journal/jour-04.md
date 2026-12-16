# MD-102 – Jour 04 – 2026-12-16 (mercredi, 2 h)

## Objectif
Suivre le module B2 et écrire une première correction automatique (remediation) en PowerShell.

## Réalisé
- [x] Module : [Surveiller et maintenir les périphériques avec Intune](https://learn.microsoft.com/en-us/training/modules/monitor-maintain-devices-intune/)
- [x] Scripts `scripts/Detect-Spooler.ps1` et `scripts/Remediate-Spooler.ps1`, testés en local (cas normal et cas de panne)
- [x] Quiz B2 : 3/5

## Ce que j'ai retenu
- Correction automatique = 2 scripts : détection (exit 1 = problème, exit 0 = OK), puis correction seulement si exit 1
- Intune exécute ces scripts avec le compte SYSTEM par défaut
- Endpoint Analytics : performances de démarrage, fiabilité des applications, scores des appareils
- Rapports : conformité, mises à jour de fonctionnalité, export en CSV

## Difficultés
- `Stop-Service` refusé : fenêtre PowerShell non élevée → ouvrir une fenêtre Admin
- Accents cassés (`redÃ©marrÃ©`) : problème d'encodage → pas d'accents dans les messages des scripts
- `dubious ownership` : la fenêtre Admin s'exécute avec un autre compte (uriel) → Git dans une fenêtre normale, Admin seulement pour l'administration
- Leçon : toujours tester le scénario de panne, pas seulement le cas où tout va bien

## Pratique reportée
Import des deux scripts dans Intune (Remediations) et exécution sur la VM (semaine 3)

## Prochaine séance
Module B3 : gérer les mises à jour et le cycle de vie Windows avec Intune
