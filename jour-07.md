# MD-102 – Jour 07 – 2026-12-19 (samedi, 3 h)

## Objectif
Créer la VM Windows 11 Entreprise qui servira de poste géré par Intune.

## Réalisé
- [x] VM `LAB-W11-01` dans VMware Workstation : Windows 11 Entreprise évaluation (26H2, fr-fr), 4 Go, 2 cœurs, disque 64 Go, NAT
- [x] TPM virtuel (chiffrement partiel : seulement les fichiers nécessaires au TPM)
- [x] Compte local `labadmin` (pas de compte Microsoft ni professionnel)
- [x] VMware Tools, PC renommé, Windows Update
- [x] Vérifications : `Get-Tpm` = True, `Confirm-SecureBootUEFI` = True
- [x] `dsregcmd /status` : AzureAdJoined NO, DomainJoined NO, WorkplaceJoined NO → point zéro
- [x] Instantané `01-base-propre`

## Difficultés
- Adresse 169.254.x.x (APIPA) dans la VM, sans passerelle → le DHCP ne répondait pas
  - Écarté : mode NAT, services VMware (Running), carte VMnet8 de l'hôte (Up)
  - Cause : DHCP désactivé sur VMnet8 dans l'éditeur de réseau virtuel (réglage resté du labo AD, où le contrôleur de domaine faisait le DHCP)
  - Solution : cocher « Utiliser le service DHCP local » sur VMnet8 → IP 192.168.237.128, passerelle .2, ping OK
- `Confirm-SecureBootUEFI` = False (UEFI, mais Secure Boot désactivé) → VM Settings > Options > Advanced > Enable secure boot

## Leçon
Dépanner couche par couche : carte réseau → adresse IP → passerelle → Internet. 169.254 = problème de DHCP.

## Prochaine séance
Début de l'essai Intune : création du tenant, jonction de la VM à Entra ID
