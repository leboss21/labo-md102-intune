# MD-102 – Laboratoire Microsoft Intune (Endpoint Administrator)

Préparation de la certification **Microsoft 365 Certified: Endpoint Administrator Associate (MD-102)** par la pratique : gestion des postes Windows et des appareils mobiles avec **Microsoft Intune** et **Microsoft Entra ID**.

- **Auteur :** AYIH Uriel Nathan – Montréal
- **Début :** 12 décembre 2026
- **Examen visé :** mi-février 2027 (en français)
- **Statut :** 🟡 en cours

## Objectif

Apprendre à gérer un parc d'appareils comme en entreprise : inscription des appareils, conformité, accès conditionnel, Autopilot, déploiement d'applications, sécurité et mises à jour, le tout dans un tenant de test.

## Lien avec mon laboratoire Active Directory

Ce dépôt prolonge mon [laboratoire Active Directory](https://github.com/TON-COMPTE/TON-DEPOT-AD) (domaine `lab.local`, GPO, WSUS, PowerShell, synchronisation Entra ID). Le but est de passer de la gestion locale à la gestion dans le cloud :

| Local (labo AD) | Cloud (Intune / Entra ID) |
|---|---|
| GPO | Profils de configuration, Group Policy analytics |
| WSUS | Anneaux de mise à jour, Windows Autopatch |
| Unités d'organisation et groupes AD | Groupes Entra dynamiques, filtres |
| Jonction au domaine | Jonction Entra / jonction hybride |
| BitLocker et LAPS par GPO | Endpoint security, Windows LAPS |

## Environnement

- Tenant d'essai : Microsoft Intune + Microsoft Entra ID P2 + Microsoft 365 E5 (sans données réelles)
- VMware Workstation Pro, VM `LAB-W11-01` : Windows 11 Entreprise (évaluation), TPM virtuel, Secure Boot, réseau NAT
- Microsoft Graph PowerShell 2.42.0 (modules ciblés, sur le poste d'administration)

## Programme de l'examen (version du 27 octobre 2026)

| Domaine | Poids | Avancement |
|---|---|---|
| 1. Préparer l'infrastructure pour les appareils | 20–25 % | 🟡 théorie terminée, pratique à venir |
| 2. Gérer et maintenir les appareils | 25–30 % | 🟡 théorie terminée, pratique à venir |
| 3. Protéger les appareils | 15–20 % | 🟡 en cours |
| 4. Gérer et sécuriser les applications | 15–20 % | 🟢 théorie et pratique terminées |
| 5. Automatisation, surveillance et rapports | 10–15 % | ⚪ à venir |

## Structure du dépôt

```
md102-intune-lab/
├── README.md        ← ce fichier
├── journal/         ← un fichier par séance (jour-01.md, jour-02.md…)
├── scripts/         ← scripts PowerShell / Microsoft Graph
├── gpo-export/      ← GPO exportées du labo AD (Group Policy analytics)
└── captures/        ← captures d'écran (sans données sensibles)
```

## Journal

| Jour | Date | Sujet |
|---|---|---|
| [01](journal/jour-01.md) | 2026-12-12 | Stratégies de gestion, Entra ID pour les appareils, identité et authentification des appareils |
| [02](journal/jour-02.md) | 2026-12-13 | Inscription des appareils dans Intune, Windows Autopilot |
| [03](journal/jour-03.md) | 2026-12-15 | Quiz du parcours A, profils de configuration et conformité (B1) |
| [04](journal/jour-04.md) | 2026-12-16 | Surveillance des appareils (B2), première correction automatique PowerShell |
| [05](journal/jour-05.md) | 2026-12-17 | Mises à jour et cycle de vie Windows (B3) |
| [06](journal/jour-06.md) | 2026-12-18 | Dépannage des appareils et des stratégies (B4), bilan du parcours B |
| [07](journal/jour-07.md) | 2026-12-19 | Création de la VM Windows 11 (TPM, Secure Boot), dépannage DHCP VMware |
| [08](journal/jour-08.md) | 2026-12-20 | Microsoft Graph PowerShell, révision des parcours A et B |
| [09](journal/jour-09.md) | 2026-12-21 | Tenant d'essai, licences Entra ID P2, jonction Entra et inscription Intune de la VM |
| [10](journal/jour-10.md) | 2026-12-22 | Groupe dynamique, restrictions d'inscription, Windows LAPS |
| [11](journal/jour-11.md) | 2026-12-23 | Premier profil de configuration et stratégie de conformité, dépannage des attributions |
| [12](journal/jour-12.md) | 2026-12-24 | Compte local et compte Entra, BitLocker, anneaux de mise à jour, script Spooler déployé |
| [13](journal/jour-13.md) | 2026-12-25 | Essai Microsoft 365 E5, déploiement d'applications (C1), Portail d'entreprise |
| [14](journal/jour-14.md) | 2026-12-26 | Application Win32 (7-Zip, .intunewin), remédiation Spooler détection + correction |
| [15](journal/jour-15.md) | 2026-12-27 | Protection des applications (MAM) sur un téléphone Android personnel non inscrit |
| [16](journal/jour-16.md) | 2026-12-28 | Filtre d'attribution, configuration d'Outlook mobile, cycle de vie des applications (C3) |
| [17](journal/jour-17.md) | 2026-12-29 | Panne de détection 0x87D1041C lue dans AppWorkload.log, Endpoint Analytics (C4) |
| [18](journal/jour-18.md) | 2026-12-30 | Catalogue d'applications d'entreprise (Notepad++), bilan du parcours C |
| [19](journal/jour-19.md) | 2026-12-31 | Intégration de la VM à Microsoft Defender for Endpoint (EDR) |
| [20](journal/jour-20.md) | 2027-01-01 | Stratégie BitLocker Intune (XTS-AES 256, chiffrement silencieux), rotation de la clé de récupération |
| [21](journal/jour-21.md) | 2027-01-02 | Règles ASR, test de détection Defender, risque de l'appareil (Zero Trust) |

## Ressources

- [Guide d'étude officiel MD-102](https://learn.microsoft.com/credentials/certifications/resources/study-guides/md-102)
- [Cours MD-102T00-A : Manage and secure Microsoft 365 endpoints by using Intune](https://learn.microsoft.com/training/courses/md-102t00)
- [Page de la certification et de l'examen MD-102](https://learn.microsoft.com/credentials/certifications/modern-desktop/)
- [Documentation Microsoft Intune](https://learn.microsoft.com/intune/)

## Certifications

- ✅ Microsoft Azure Fundamentals (AZ-900) – décembre 2026
- 🟡 Microsoft 365 Endpoint Administrator (MD-102) – en préparation
