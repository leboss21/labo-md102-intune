# MD-102 – Jour 13 – 2026-12-25 (vendredi)

## Objectif
Ajouter l'essai Microsoft 365 E5, suivre le module C1 et déployer une première application.

## Réalisé
- [x] Essai Microsoft 365 E5 ajouté (fin 25/01/2027, facturation récurrente désactivée) ; licences à attribuer à emp01 et admin
- [x] Vérification de l'essai Intune : 2/25 licences, facturation récurrente désactivée, fin 21/01/2027
- [x] Module : [Déployer et gérer les applications avec Intune](https://learn.microsoft.com/en-us/training/modules/deploy-manage-applications-intune/)
- [x] Application Microsoft Store (nouvelle) « Portail d'entreprise » : Obligatoire, contexte Système, `GRP-USR-Employes` → Installé
- [x] emp01 peut de nouveau synchroniser depuis le Portail d'entreprise (Paramètres de Windows bloqués par mon profil)
- [x] Quiz C1 : 4/5

## Pourquoi Microsoft 365 E5
- Contient Intune, Entra ID P2, Windows Entreprise E5, Defender for Endpoint, applications Microsoft 365
- Débloque les corrections automatiques, les mises à jour de fonctionnalité et le parcours D
- Prolongeable une fois (rappel le 10 janvier) → couvre l'examen ; inutile de prolonger l'essai Intune seul

## Ce que j'ai retenu (C1)
- Obligatoire = installé automatiquement ; Disponible = l'utilisateur l'installe depuis le Portail d'entreprise (groupe d'utilisateurs)
- Application Win32 : convertie en `.intunewin` avec `IntuneWinAppUtil.exe`
- Règles de détection : vérifier si l'application est déjà installée (fichier, registre, code MSI, script)
- Applications Win32 et Store (nouvelle) → installées par l'IME, pas par le MDM

## Prochaine séance
Déployer une application Win32 (.intunewin) avec règle de détection ; tester les corrections automatiques avec la licence E5
