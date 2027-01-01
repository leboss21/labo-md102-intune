# MD-102 – Jour 20 – 2027-01-01 (vendredi)

## Objectif
Module D2 : reprendre la main sur BitLocker avec une stratégie Intune, et faire une rotation de la clé de récupération.

## Réalisé
- [x] Module : [Implémenter le chiffrement des appareils et les stratégies de sécurité](https://learn.microsoft.com/en-us/training/modules/implement-device-encryption/)
- [x] Stratégie `ENC-BitLocker-Windows` (Sécurité du point de terminaison > Chiffrement de disque) → `GRP-DEV-Windows` :
  - Exiger le chiffrement : Activé ; avertissement autre chiffrement : Désactivé ; chiffrement par utilisateur standard : Activé (chiffrement silencieux)
  - Rotation du mot de passe de récupération : appareils joints à Entra ID
  - Lecteur du système : XTS-AES 256, chiffrement complet ; récupération sauvegardée dans Entra avant d'activer BitLocker
- [x] Hypothèse confirmée : le disque reste en XTS-AES 128, espace utilisé seulement (Windows ne rechiffre pas tout seul)
- [x] Clé de récupération (ID + 48 chiffres) visible dans Intune
- [x] Rotation de la clé BitLocker (fiche de l'appareil > menu Sécurisé) → nouvelle clé
- [x] Quiz D2 : 4/5

## Difficultés
- Rapport de chiffrement introuvable dans Rapports → Appareils > Moniteur > « État de cryptage de l'appareil »
- Rapports à l'ancien état : dernier check-in de la veille (VM éteinte) → toujours vérifier la date du dernier check-in
- Réglages de récupération faits dans « Fixed Data Drives » (disque D:) au lieu de « Operating System Drives » (C:)
- Protecteur TPM absent d'une sortie de `manage-bde` copiée en partie → `manage-bde -protectors -add C: -tpm` : erreur 0x80310031 (un seul protecteur de ce type) = le TPM était bien là
- Actions de sécurité (rotation BitLocker, rotation LAPS) cachées dans le menu déroulant « Sécurisé » de la fiche de l'appareil

## Ce que j'ai retenu
- Chiffrement silencieux = pas d'avertissement + autorisation pour les utilisateurs standard (pas de PIN au démarrage)
- Changer la méthode ne rechiffre pas un disque déjà chiffré : déchiffrer puis laisser la stratégie chiffrer
- Clé lue à quelqu'un = rotation ; « AD DS » dans les libellés = Entra ID pour un appareil joint à Entra
- Avant tout redémarrage : un protecteur TPM présent + une clé de récupération sauvegardée
- Relancer une commande avant de conclure sur une sortie incomplète

## Prochaine séance
Module D3 : protection avancée contre les menaces (Defender) ; test de détection
