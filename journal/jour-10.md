# MD-102 – Jour 10 – 2026-12-22 (mardi, 2 h)

## Objectif
Pratiquer le parcours A dans le tenant : groupe dynamique, restrictions d'inscription, administrateur local.

## Réalisé
- [x] Groupe dynamique `GRP-DEV-Windows`, règle `(device.deviceOSType -eq "Windows")` → `LAB-W11-01` ajouté automatiquement
- [x] Groupe assigné `GRP-USR-Employes` (emp01)
- [x] Restrictions par défaut lues : limite de 5 appareils par utilisateur ; appareils personnels Windows autorisés (« Accorder » dans la stratégie par défaut)
- [x] Restriction `LIM-3-appareils` (limite 3) attribuée à `GRP-USR-Employes` ; la stratégie par défaut reste en dernière priorité
- [x] Vérification Graph : `GRP-DEV-Windows` de type `DynamicMembership`

## Constat de sécurité
- `net localgroup Administrateurs` dans la VM : emp01 est administrateur local, sans aucun rôle dans le tenant
- Cause : paramètre Entra « L'utilisateur qui inscrit son appareil est ajouté comme administrateur local » = Tous (par défaut)
- En entreprise : réglage sur Aucun + Windows LAPS (mot de passe admin unique par PC) + EPM pour les élévations ponctuelles

## Windows LAPS (2e heure)
- [x] Microsoft Entra LAPS activé (Entra > Paramètres des appareils)
- [x] Stratégie Intune `LAPS-Windows` (Protection du compte) : sauvegarde dans Entra, rotation 7 jours, compte `labadmin`, 14 caractères ; attribuée à `GRP-DEV-Windows`
- [x] Mot de passe récupéré dans Intune (Appareils > LAB-W11-01 > Mot de passe administrateur local)
- [x] Test sans déconnecter l'employé : `runas /user:LAB-W11-01\labadmin powershell` puis `whoami`
- [x] emp01 retiré du groupe Administrateurs : `net localgroup Administrateurs` n'affiche plus que labadmin

## Difficultés (LAPS)
- Copier-coller impossible sur l'écran de connexion Windows → test par `runas` dans la session ouverte (le collage fonctionne dans cmd)
- `.\labadmin` = compte local de ce PC (point = ce PC, sans espace)

## Ce que j'ai retenu
- LAPS : un mot de passe admin local unique par PC, aléatoire, renouvelé automatiquement, sauvegardé dans Entra et consultations tracées → empêche le déplacement latéral si un PC est compromis
- LAPS ne touche pas les comptes des employés, seulement le compte admin local
- Groupe dynamique = Entra ID P1 minimum ; l'appartenance se met à jour seule après quelques minutes
- Restrictions : la stratégie par défaut a toujours la priorité la plus basse
- Les paramètres de jonction Entra s'appliquent aux futures jonctions, pas aux appareils déjà joints

## Prochaine séance
Profils de configuration et stratégie de conformité (pratique du parcours B)
