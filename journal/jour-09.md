# MD-102 – Jour 09 – 2026-12-21 (lundi)

## Objectif
Créer le tenant d'essai Intune et joindre la VM à Entra ID avec inscription automatique dans Intune.

## Réalisé
- [x] Tenant d'essai créé (30 jours, fin vers le 20 janvier) ; MFA configurée (Microsoft Authenticator)
- [x] Facturation vérifiée : produits en « Évaluation »
- [x] Autorité MDM = Microsoft Intune
- [x] Essai Microsoft Entra ID P2 ajouté ; MDM user scope = Tous
- [x] Utilisateur `emp01` (sans rôle d'admin) avec licences Intune + Entra ID P2
- [x] Connexion Microsoft Graph PowerShell au tenant (`Connect-MgGraph`, `Get-MgUser`)
- [x] VM jointe à Entra ID : `dsregcmd /status` → AzureAdJoined NO → YES
- [x] VM inscrite dans Intune : bouton « Info » dans Accès Professionnel ou scolaire ; visible dans Appareils > Windows

## Résultat de `dsregcmd /status`
| Ligne | Avant | Après | Signification |
|---|---|---|---|
| AzureAdJoined | NO | YES | Appareil Entra joined |
| DomainJoined | NO | NO | Pas de domaine local, donc pas hybride |
| TpmProtected | – | YES | Clés de l'appareil protégées par le TPM |
| DeviceAuthStatus | – | SUCCESS | Authentification de l'appareil réussie |
| TenantName | – | Labo Uriel | Bon tenant |

## Captures
![Avant la jonction](../captures/jour-09-dsregcmd-avant.png)
![Après la jonction](../captures/jour-09-dsregcmd-apres.png)

## Difficultés
- Bandeau « inscription automatique réservée à Entra ID Premium » : l'essai contenait seulement « Microsoft Intune », sans Entra ID P1 → ajout de l'essai Entra ID P2
- Graph 403 Forbidden : WAM m'avait connecté avec mon compte personnel (tenant 9188040d…) → `Disconnect-MgGraph` puis `Connect-MgGraph -TenantId <domaine>` avec le compte admin
- `-TenantId` attend le domaine du tenant (ou son GUID), pas l'adresse d'un utilisateur

## Ce que j'ai retenu
- Joindre à Entra (identité) ≠ inscrire dans Intune (gestion) : deux étapes, deux preuves
- Inscription automatique, groupes dynamiques, accès conditionnel → Entra ID P1 minimum
- Toujours vérifier le contexte (`Get-MgContext`) avant d'accuser les autorisations
- Flouter les identifiants (TenantId, DeviceId, Thumbprint) avant de publier des captures

## Prochaine séance
Groupes dynamiques, restrictions d'inscription, rôles (pratique du parcours A)
