# MD-102 – Jour 11 – 2026-12-23 (mercredi, 2 h)

## Objectif
Créer un premier profil de configuration (équivalent d'une GPO) et le vérifier sur la VM.

## Réalisé
- [x] Profil `CFG-W11-Base` (catalogue de paramètres) :
  - Machine Inactivity Limit = 300 s (paramètre appareil) → Réussite
  - Prohibit access to Control Panel and PC settings (paramètre utilisateur) → Panneau de configuration bloqué pour emp01
- [x] Attributions : `GRP-DEV-Windows` (appareils) + `GRP-USR-Employes` (utilisateurs)
- [x] Première vraie connexion d'emp01 sur la VM (création de son profil Windows)
- [x] Stratégie de conformité `CMP-W11-Base` créée (BitLocker, démarrage sécurisé, pare-feu, antivirus ; non conforme après 0 jour), attribuée à `GRP-DEV-Windows`
- [ ] Résultat de la conformité → en attente (synchronisation bloquée à l'étape « Notification de l'appareil »)

## Hypothèse à vérifier demain
- Mon hypothèse : BitLocker n'est pas activé → appareil non conforme
- Intune affiche encore « Conforme » : ancien état (sans stratégie) ou chiffrement automatique de Windows 11 ?
- Vérification : `manage-bde -status C:` (via `runas` labadmin) + état de chaque paramètre dans Intune

## Difficultés
- Rapport à 0 partout → groupe placé dans « Exclus » au lieu d'« Inclus » (l'exclusion l'emporte toujours)
- Paramètre utilisateur « Non applicable » → attribué seulement à un groupe d'appareils ; ajout du groupe d'utilisateurs
- Registre vide, aucune ligne emp01 dans le rapport → tous les tests étaient faits dans la session labadmin
  - HKCU = registre de l'utilisateur connecté ; labadmin (compte local) ne reçoit pas les stratégies utilisateur d'Intune
  - emp01 ne s'était jamais connecté à la VM : la jonction (jour 09) avait été faite depuis la session labadmin
  - Le PIN créé ce matin appartenait à labadmin, pas à emp01
- emp01 ne peut plus ouvrir Paramètres pour synchroniser → effet de bord de mon profil (« Control Panel **and PC settings** ») ; synchronisation lancée depuis Intune (action à distance)
- Synchronisation à distance : Intune notifie l'appareil, puis attend qu'il se manifeste (quelques minutes)

## Ce que j'ai retenu
- Paramètre utilisateur → groupe d'utilisateurs ; paramètre appareil → groupe d'appareils
- « Non applicable » = souvent mauvais type de cible, pas une panne
- Toujours taper `whoami` avant un test
- Windows Hello : le PIN est lié à un compte ET à un appareil
- Lire le nom complet d'un paramètre avant de le déployer (effets de bord) ; préférer « Settings Page Visibility » pour masquer seulement certaines pages
- Un appareil sans stratégie de conformité est marqué « Conforme » par défaut

## Prochaine séance
Revoir labadmin / emp01 avec des cas de figure (qui a accès à quoi), puis résultat de la conformité et vérification de BitLocker
