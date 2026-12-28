# MD-102 – Jour 16 – 2026-12-28 (lundi, 2 h)

## Objectif
Module C3 : cycle de vie des applications, filtres d'attribution et configuration d'applications.

## Réalisé
- [x] Module : [Gérer le cycle de vie des applications et l'expérience utilisateur](https://learn.microsoft.com/en-us/training/modules/manage-application-lifecycle-intune/)
- [x] Filtre `FLT-Windows-Entreprise` : `(device.deviceOwnership -eq "Corporate")` → aperçu : LAB-W11-01
- [x] Filtre appliqué à l'attribution Disponible de 7-Zip (`GRP-USR-Employes`, mode Inclure)
- [x] Stratégie de configuration d'applications `CFG-Outlook-Mobile` (applications gérées, Outlook) :
  - Boîte de réception Prioritaire : Non
  - Signature de l'application par défaut : Non
- [x] Téléphone : onglets Prioritaire / Autres disparus, signature « Obtenir Outlook pour Android » retirée
- [x] Quiz C3 : 5/5

## Ce que j'ai retenu
- « Non configuré » ≠ désactivé : Intune ne gère pas le réglage, le comportement par défaut s'applique
- Filtre d'attribution : affine une attribution à l'enregistrement de l'appareil, sans créer de nouveau groupe
- Remplacement (supersedence) : une nouvelle version remplace l'ancienne, avec désinstallation possible
- Retirer une application des appareils : attribution « Désinstaller » (la supprimer d'Intune ne la désinstalle pas)
- Protection d'applications (C2) = ce que l'utilisateur ne peut pas faire avec les données ; configuration d'applications (C3) = comment l'application est réglée
- Boîte Prioritaire désactivée → moins de courriels « perdus » dans Autres ; signature retirée → image professionnelle

## Prochaine séance
Module C4 : surveiller et optimiser les performances des applications
