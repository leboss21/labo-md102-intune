# MD-102 – Jour 19 – 2026-12-31 (jeudi, 2 h 30)

## Objectif
Début du parcours D : intégrer la VM à Microsoft Defender for Endpoint avec Intune.

## Réalisé
- [x] Module : [Implémenter la sécurité des points de terminaison avec Defender et Intune](https://learn.microsoft.com/en-us/training/modules/implement-defender-endpoint-intune/)
- [x] Portail Defender (`security.microsoft.com`) : Paramètres > Sécurité des points de terminaison > Fonctionnalités avancées > Connexion à Microsoft Intune = Activé
- [x] Intune : Sécurité du point de terminaison > Microsoft Defender for Endpoint > connexion des appareils Windows activée
- [x] Stratégie EDR `EDR-Windows` (package « Automatique depuis le connecteur ») → `GRP-DEV-Windows`
- [x] VM : service `Sense` = Running ; `OnboardingState` = 1
- [x] LAB-W11-01 visible dans le portail Defender (Ressources > Appareils)
- [x] Quiz D1 : 5/5
- [ ] Test de détection → reporté (module D3)
- [ ] Notepad++ (catalogue) → à vérifier

## Difficultés
- Menus du portail Defender différents de la documentation → Settings > Sécurité des points de terminaison > Général > Fonctionnalités avancées, puis « Enregistrer les préférences »
- Mot de passe labadmin changé tout seul → action après authentification de Windows LAPS (rotation après utilisation du compte)
- Entrée « Mot de passe d'administrateur local » introuvable → plus bas dans le menu de la fiche de l'appareil ; autres chemins : Entra, ou `Get-LapsAADPassword -DeviceIds LAB-W11-01 -IncludePasswords -AsPlainText`

## Ce que j'ai retenu
- Antivirus Defender (dans Windows) = bloque ; Defender for Endpoint (EDR) = détecte, enquête, retrace l'attaque
- Connecteur Intune ↔ Defender : intégration automatique + niveau de risque de l'appareil dans la conformité
- Capteur EDR = service `Sense` ; investigation dans le portail Defender
- LAPS : chaque consultation du mot de passe est tracée ; on ne devine jamais, on récupère

## Prochaine séance
Module D2 : chiffrement et sécurité des appareils (BitLocker géré par Intune)
