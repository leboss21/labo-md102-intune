# MD-102 – Jour 03 – 2026-12-14 et 2026-12-15

## Objectif
Consolider le parcours A (quiz) et commencer le parcours B avec le module B1.

## Réalisé
- [x] Quiz parcours A : 16/25 (module 4 : 5/5 ; module 3 : 2/5, point faible)
- [x] Module : [Configurer les profils de périphériques et la gestion des politiques](https://learn.microsoft.com/en-us/training/modules/configure-device-profiles-intune/)
- [x] Mini-quiz B1 : 3/5

## Paires à ne pas confondre
- Retire (données pro seulement) / Wipe (tout l'appareil)
- Joindre à Entra (paramètre Entra ID) / Inscrire dans Intune (restrictions Intune)
- Entra registered (appareil perso) / Entra joined (appareil d'entreprise)
- TPM (puce qui garde les clés) / BitLocker (chiffrement du disque)
- ESP (progression au 1er démarrage) / Company Portal (installer des applis plus tard)
- Conflit entre profils de configuration = statut « Conflict » / entre stratégies de conformité = la plus restrictive s'applique

## Ce que j'ai retenu (B1)
- Profil de configuration = comment régler l'appareil ; stratégie de conformité = ce qu'il doit respecter
- Conformité + accès conditionnel = bloquer les appareils non conformes
- Filtre d'attribution : évalué au contact avec Intune, plus rapide qu'un groupe dynamique
- Group Policy analytics : import de l'export XML d'une GPO pour voir ce qui migre

## Pratique reportée
Création d'un profil et d'une stratégie de conformité, import d'une GPO dans Group Policy analytics (semaine 3)

## Prochaine séance
Module B2 : surveiller et maintenir les périphériques avec Intune
