# MD-102 – Jour 12 – 2026-12-24 (jeudi, 3 h)

## Objectif
Clarifier labadmin / emp01 (qui a accès à quoi) et vérifier la conformité BitLocker de la VM.

## Réalisé
- [x] Cas de figure labadmin / emp01 + 3 tests dans la VM
- [x] Test B (session emp01) : `NoControlPanel : 1` dans HKCU → paramètre utilisateur appliqué
- [x] Test C (`runas` labadmin) : `whoami` = lab-w11-01\labadmin, HKCU vide → HKCU = registre du compte lancé
- [x] `manage-bde -status C:` (fenêtre labadmin élevée) : BitLocker activé
- [x] Conformité `CMP-W11-Base` : tous les paramètres conformes
- [x] Clé de récupération BitLocker visible dans Intune (Appareils > LAB-W11-01 > Clés de récupération)
- [x] Quiz cas pratiques : 5/5

## labadmin / emp01
| | labadmin | emp01 |
|---|---|---|
| Compte | Local (existe seulement sur ce PC) | Entra ID (cloud) |
| Mot de passe | LAPS (unique, rotation 7 jours) | Entra + PIN lié à ce PC |
| Droits | Administrateur | Utilisateur standard |
| Stratégies utilisateur Intune | Jamais | Oui |
| Sans connexion à Entra | Fonctionne toujours (porte de secours) | Seulement avec identifiants en cache |

## BitLocker
- Hypothèse (BitLocker désactivé → non conforme) : FAUSSE
- Chiffrement automatique de Windows 11 à la connexion du compte Entra : espace utilisé chiffré, XTS-AES 128, protecteurs TPM + mot de passe numérique (clé de récupération)
- Secure Boot vérifie la signature du code de démarrage ; le TPM mesure le démarrage et ne libère la clé que si rien n'a changé ; BitLocker rend le disque illisible en cas de vol

## Difficultés
- `runas` : erreur 1326 (mot de passe incorrect) → mot de passe LAPS recopié depuis Intune avec le bouton Copier
- Après l'échec de `runas`, les commandes tournaient encore dans la fenêtre d'emp01 → `whoami` l'a révélé
- Fenêtre `runas` = droits limités (UAC) → `Start-Process powershell -Verb RunAs` pour élever

## 2e partie : mises à jour et script Spooler
- [x] Groupe assigné vide `GRP-DEV-Production` (représente le reste du parc ; une VM dans deux anneaux = conflit)
- [x] Anneaux `RING-Pilote` (report qualité 2 j → `GRP-DEV-Windows`) et `RING-Production` (7 j → `GRP-DEV-Production`)
- [x] Contre-test chez labadmin : Windows Update affiche « gérées par votre organisation » → paramètre appareil, s'applique à tous les comptes
- [ ] Stratégie de mise à jour de fonctionnalité → non créée : licence Windows avec droit Autopatch requise (absente du tenant)
- [ ] Corrections automatiques (Remediations) → non utilisées : licence Windows Entreprise E3/E5 requise ; ne pas confirmer une licence qu'on n'a pas
- [x] Script de plateforme `SCR-Fix-Spooler` (SYSTEM, pas de signature, 32 bits) : Spooler arrêté → redémarré par Intune
  - Journal IME : `[PowerShell] User Id = 00000000-…` (contexte SYSTEM), `policy result = Success`, `ProvisioningComplete`
  - Rapport Intune : Réussite

## Licences : qui exige quoi
| Fonction | Licence |
|---|---|
| Anneaux de mise à jour, scripts de plateforme | Intune seulement |
| Mises à jour de fonctionnalité, accélérées, pilotes | + Windows avec droit Autopatch (Entreprise E3/E5…) |
| Corrections automatiques | + Windows Entreprise E3/E5 (ou A3/A5, VDA) |

## Difficultés (2e partie)
- Connexion `.\labadmin` refusée avec le bon mot de passe → je tapais `/` au lieu de `\` ; signe : « Se connecter à : LAB-W11-01 » n'apparaissait pas
- Le PIN de labadmin demandait le mot de passe → LAPS l'avait changé, Windows Hello exige le nouveau une fois
- Action « Faire pivoter le mot de passe » absente de l'interface → outils locaux : `Invoke-LapsPolicyProcessing`, `Reset-LapsPassword`
- Même en session admin, il faut élever la fenêtre (UAC) pour `Stop-Service`
- Les scripts passent par l'IME (cycle ~8 h), pas par la synchro MDM → `Restart-Service IntuneManagementExtension`

## Ce que j'ai retenu
- Avant d'accuser le mot de passe, vérifier l'identifiant
- PowerShell 32 bits : redirection de System32 et de HKLM\SOFTWARE → 64 bits si le script touche le registre ou System32
- Toujours vérifier une hypothèse avant de conclure qu'un outil se trompe
- En entreprise, gérer BitLocker par Intune (XTS-AES 256, clé sauvegardée dans Entra avant le chiffrement)

## Prochaine séance
Vérifier la disponibilité d'un essai Microsoft 365 E5 (Windows Entreprise, Defender) ; suite du parcours C (applications)
