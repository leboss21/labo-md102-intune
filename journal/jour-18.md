# MD-102 – Jour 18 – 2026-12-30 (mercredi, 2 h)

## Objectif
Module C5 : catalogue d'applications d'entreprise (Enterprise App Management) ; fin du parcours C.

## Réalisé
- [x] Module : [Gérer les applications du catalogue d'applications d'entreprise](https://learn.microsoft.com/en-us/training/modules/manage-enterprise-application-catalog/)
- [x] Modules complémentaires Intune tous actifs grâce à l'essai Microsoft 365 E5 (EAM, Remote Help, EPM, Analytique avancée, PKI cloud…)
- [x] Notepad++ (x64, .exe) ajouté depuis le catalogue : commande `/S`, détection et version remplies par Microsoft
- [x] Constat : mise à jour automatique → Obligatoire seulement ; remplacement → Obligatoire et Disponible
- [x] Attribution Obligatoire → `GRP-USR-Employes` + filtre `FLT-Windows-Entreprise`
- [x] Applications découvertes : seulement 7-Zip (inventaire tous les 7 jours, applications Store pas toujours listées)
- [x] Endpoint Analytics : premières données reçues
- [x] Quiz C5 : 5/5
- [ ] Installation de Notepad++ → échec, en cours (nouvelle tentative au prochain cycle de l'IME)

## Panne Notepad++ (en cours)
| Vérification | Résultat |
|---|---|
| Filtre | `Applicability: Applicable` ✅ |
| Cible | emp01 (`TargetType 1`, même UserId) ✅ |
| Détection avant installation | clé `HKLM\…\Uninstall\Notepad++`, DisplayVersion ≥ 8.9.9.1 → non détecté (normal) |
| Licence EAM | Active ✅ |
| Téléchargement | 7 048 708 / 7 048 708 octets à 10:25:04 ✅ |
| Espace libre de la VM | 37,6 Go ✅ |
| Erreur | 50 ms après le téléchargement : `-2016214936` = 0x87D30068 (famille 0x87D300xx = contenu) |
- Prochaines étapes : état du service (Administration du locataire > État du locataire), nouvelle tentative de l'IME ; en entreprise : ticket Microsoft avec heure, code et extrait du journal
- Leçon : un champ vide dans un rapport (`DownloadStartTimeUTC`) ne prouve rien ; le journal détaillé l'emporte

## Bilan du parcours C (5 modules)
| Module | Pratique | Quiz |
|---|---|---|
| C1 Déployer et gérer les applications | Portail d'entreprise (Store) | 4/5 |
| C2 Protection des applications (MAM) | Outlook sur Android personnel | 5/5 |
| C3 Cycle de vie et expérience utilisateur | Filtre, configuration d'Outlook | 5/5 |
| C4 Surveiller les applications | Panne 0x87D1041C, Endpoint Analytics | 4/5 |
| C5 Catalogue d'applications d'entreprise | Notepad++ (en cours) | 5/5 |
(+ jour 14 : application Win32 7-Zip et remédiation Spooler)

## Ce que j'ai retenu
- Catalogue : Microsoft emballe, fournit commandes, détection et mises à jour
- Mise à jour automatique (Obligatoire seulement) ou remplacement (tester chaque version sur un pilote)
- EAM fait partie de la suite Intune, incluse dans Microsoft 365 E5 depuis juillet 2026

## Prochaine séance
Vérifier Notepad++ ; parcours D : sécurité des points de terminaison avec Defender et Intune (D1)
