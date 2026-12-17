# MD-102 – Jour 05 – 2026-12-17 (jeudi)

## Objectif
Suivre le module B3 : mises à jour et cycle de vie de Windows avec Intune.

## Réalisé
- [x] Échauffement : 2/3 (conflits profils / conformité à revoir)
- [x] Module : [Gérer les mises à jour et le cycle de vie Windows](https://learn.microsoft.com/en-us/training/modules/manage-windows-updates-intune/)
- [x] Quiz B3 : 2/5 → point faible, relire l'unité 3

## Ce que j'ai retenu (les 3 outils de mise à jour)
- Anneau de mise à jour = QUAND installer les correctifs mensuels (délais, échéances) → mes groupes WSUS test/production
- Mise à jour de fonctionnalité = QUELLE version de Windows garder ou installer (ex. rester en 24H2)
- Mise à jour accélérée (expedite) = correctif URGENT, ignore le délai de l'anneau
- Hotpatch = correctifs de sécurité sans redémarrage (sauf certains mois)
- Autopatch = service Microsoft qui gère les mises à jour par vagues à ma place

## Vocabulaire (EN → FR)
quality update = mise à jour de qualité · feature update = mise à jour de fonctionnalité · deferral = report · expedite = accélérer

## Pratique reportée
Script `Detect-LastUpdate.ps1` (aucune mise à jour depuis 30 jours) ; anneaux et stratégie de fonctionnalité dans Intune (semaine 3)

## Prochaine séance
Relire l'unité 3 du module B3 (20 min), puis module B4 : dépanner les problèmes de périphériques et de stratégies
