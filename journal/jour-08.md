# MD-102 – Jour 08 – 2026-12-20 (dimanche)

## Objectif
Préparer le poste d'administration et réviser les parcours A et B avant le début de l'essai Intune.

## Réalisé
- [x] Modules Microsoft Graph PowerShell 2.42.0 installés sur le PC hôte (`-Scope CurrentUser`) : Authentication, Users, Groups, Identity.DirectoryManagement, DeviceManagement
- [x] Révision mixte A + B : 8/10 (1er quiz A : 16/25, soit 64 % → 80 %)

## Ce que j'ai retenu
- PC hôte = poste de l'administrateur ; VM = poste de l'employé, géré seulement par Intune
- Installer seulement les modules Graph nécessaires, tous dans la même version
- Dépôt « non approuvé » : vérifier que c'est PSGallery avant de répondre Oui ; ne pas l'approuver définitivement
- Bloquer avec un délai = stratégie de conformité (action après X jours) + accès conditionnel (appareil conforme exigé)

## Points faibles restants
- Entra registered (appareil perso + compte pro ajouté) / Entra joined (appareil d'entreprise) : 2e erreur sur ce point

## Prochaine séance
Lundi : création du tenant d'essai Intune, `Connect-MgGraph`, jonction de la VM à Entra ID
