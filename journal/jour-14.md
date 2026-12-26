# MD-102 – Jour 14 – 2026-12-26 (samedi, 3 h)

## Objectif
Déployer une première application Win32 et une vraie remédiation (détection + correction).

## Réalisé
- [x] 7-Zip (.exe x64) emballé avec `IntuneWinAppUtil.exe -c source -s 7z…-x64.exe -o output` → `.intunewin`
- [x] Application Win32 : installation `7z…-x64.exe /S`, désinstallation `"C:\Program Files\7-Zip\Uninstall.exe" /S`, contexte Système, 64 bits
- [x] Règle de détection manuelle : fichier `C:\Program Files\7-Zip\7z.exe` existe ; « application 32 bits sur client 64 bits » = Non
- [x] Attribution Obligatoire (par erreur) → 7-Zip installé automatiquement par l'IME
- [x] Attribution Disponible → désinstallé, puis installé par emp01 depuis le Portail d'entreprise
- [x] Vérification de la licence Windows confirmée (couverte par l'essai Microsoft 365 E5)
- [x] Remédiation `REM-Spooler` (Detect-Spooler + Remediate-Spooler, SYSTEM, 32 bits, toutes les heures) → `GRP-DEV-Windows`

## Preuve de la remédiation (HealthScripts.log, 12:39)
| Champ | Valeur | Signification |
|---|---|---|
| PreRemediationDetectScriptOutput | Spooler arrete | Panne détectée |
| FirstDetectExitCode | 1 | Problème trouvé → correction lancée |
| RemediationScriptOutputDetails | Spooler redemarre | Correction exécutée |
| RemediationExitCode | 0 | Correction réussie |
| PostRemediationDetectScriptOutput | Spooler OK | Nouvelle vérification |
| LastDetectExitCode | 0 | Problème résolu |
| UserId | 00000000-… | Exécuté avec SYSTEM |

## Difficultés
- Page officielle de 7-Zip : .exe au lieu du .msi → commandes et règle de détection saisies à la main ; option silencieuse `/S`
- Le fichier `.intunewin` (un seul mot) introuvable → naviguer jusqu'au dossier `output`
- 7-Zip absent du Portail : attribution en Obligatoire au lieu de Disponible
- Modification des attributions non enregistrée → toujours « Vérifier + Enregistrer » puis rouvrir pour contrôler
- Portail d'entreprise : « Applications » = catalogue proposé ; « Applications installées » = déjà sur le PC
- Bouton Créer grisé dans Remédiations → confirmation de la licence Windows (Administration du locataire > Connecteurs et jetons > Données Windows)

## Ce que j'ai retenu
- .msi : commandes standard (`msiexec /i … /qn`) remplies par Intune ; .exe : chercher l'option silencieuse de l'éditeur
- Une application Obligatoire désinstallée est réinstallée par l'IME
- Journaux IME : `IntuneManagementExtension.log` (scripts), `AppWorkload.log` (Win32), `HealthScripts.log` (remédiations)
- Script de plateforme = une seule fois ; remédiation = détection + correction selon une planification

## Prochaine séance
Module C2 : protection et sécurité des applications (MAM)
