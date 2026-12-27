# MD-102 – Jour 15 – 2026-12-27 (dimanche)

## Objectif
Protéger les données de l'entreprise sur un téléphone personnel avec une stratégie de protection d'applications (MAM), sans inscription.

## Réalisé
- [x] Module : [Implémenter la protection et la sécurité des applications avec Intune](https://learn.microsoft.com/en-us/training/modules/implement-application-protection-intune/)
- [x] Stratégie Android `APP-Mobile-BYOD` (Outlook, Teams) → `GRP-USR-Employes` :
  - sauvegarde Android : Bloquer ; envoi de données : applications gérées par la stratégie
  - couper/copier/coller : applications gérées avec « Coller dans », limite 0 caractère
  - enregistrer des copies : Bloquer ; capture d'écran : Bloquer ; chiffrement : Exiger
  - PIN pour l'accès : Exiger (6 chiffres)
- [x] Licence Microsoft 365 E5 d'emp01 et boîte aux lettres vérifiées (Outlook sur le web)
- [x] Téléphone personnel : Outlook + Portail d'entreprise installé (sans connexion ni inscription), compte emp01 ajouté
- [x] Message « Votre organisation protège ses données », PIN demandé
- [x] Tests : copie Outlook → WhatsApp bloquée ; collage WhatsApp → Outlook autorisé ; capture d'écran bloquée
- [x] Téléphone visible dans Applications > Surveiller > État de la protection des applications
- [x] Quiz C2 : 5/5

## Difficultés
- Outlook : « Ce compte ne peut pas être ajouté pour le moment » → résolu après une nouvelle tentative (piste : choix manuel du type Office 365, ou délai de la boîte aux lettres neuve)
- « Enregistrer des copies des données d'organisation » laissé sur Accorder → corrigé en Bloquer (sinon les pièces jointes peuvent sortir)

## Ce que j'ai retenu
- MAM = protéger les données dans les applications ; MDM = gérer tout l'appareil → MAM pour les appareils personnels
- Une stratégie de protection d'applications cible des utilisateurs, pas des appareils
- Android : le Portail d'entreprise doit être installé (courtier), même sans inscription
- Lancement conditionnel : bloquer selon l'état de l'appareil (rooté, version trop ancienne)
- Effacement sélectif des données d'application : supprime seulement les données de l'entreprise

## À faire à la fin du parcours C
Effacement sélectif des données d'application d'emp01 sur le téléphone, puis retrait du compte

## Prochaine séance
Module C3 : cycle de vie des applications et expérience utilisateur
