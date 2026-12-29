# MD-102 – Jour 17 – 2026-12-29 (mardi, 2 h)

## Objectif
Module C4 : surveiller les applications, lire un échec d'installation, activer Endpoint Analytics.

## Réalisé
- [x] Module : [Surveiller et optimiser les performances des applications](https://learn.microsoft.com/en-us/training/modules/monitor-optimize-application-performance-intune/)
- [x] Panne volontaire : application `TEST-7zip-detection` (même .intunewin, règle de détection sur `C:\Program Files\7-Zip-FAUX`), Obligatoire → `GRP-DEV-Windows`
- [x] Échec constaté, puis application de test supprimée (le vrai 7-Zip reste installé)
- [x] Endpoint Analytics : intégration démarrée (stratégie de collecte de données) → données dans 24 h et plus
- [x] Quiz C4 : 4/5

## Lecture du journal AppWorkload.log
| Heure | Événement |
|---|---|
| 11:36:37 | Cache vide → téléchargement du contenu (via Delivery Optimization) |
| 11:36:48 | Téléchargement terminé (1,6 Mo) |
| 11:37:03 | Installation réussie (`/S`, code 0) |
| 11:37:03 | Détection échouée → `EnforcementErrorCode -2016345060` |

- `'{0:X}' -f -2016345060` → `87D1041C` = 0x87D1041C : « application non détectée après une installation réussie »
- `MaxRetries 3`, `RetryIntervalInMinutes 5` : 3 nouvelles tentatives → le volet Dépannage affichait « En attente »
- `ReevaluationInterval 480` : cycle de l'IME de 8 heures

## Difficultés
- Les rapports d'Intune se contredisaient (Échec, En attente, vide) → aller à la source : le journal de la VM
- Endpoint Analytics : page déplacée → barre de recherche d'Intune ; « Paramètres » grisé tant que l'intégration n'est pas démarrée

## Ce que j'ai retenu
- 0x87D1041C = installation OK mais règle de détection fausse
- Un code négatif dans un journal = code d'erreur écrit en décimal → le convertir en hexadécimal
- Applications gérées = déployées par Intune ; applications découvertes = tout ce qui est installé sur l'appareil
- Endpoint Analytics (inclus dans Intune) ≠ Advanced Analytics (module payant de la suite Intune)

## Prochaine séance
Module C5 : catalogue d'applications d'entreprise ; premiers résultats d'Endpoint Analytics
