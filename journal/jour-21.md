# MD-102 – Jour 21 – 2027-01-02 (samedi)

## Objectif
Module D3 : règles ASR, test de détection Defender, risque de l'appareil dans la conformité (Zero Trust).

## Réalisé
- [x] Module : [Implémenter une protection avancée contre les menaces](https://learn.microsoft.com/en-us/training/modules/implement-advanced-threat-protection/)
- [ ] Stratégie `ASR-Windows` → `GRP-DEV-Windows` (LSASS = Bloquer ; scripts obscurcis, JS/VBS, processus enfants Office = Audit) — à confirmer avec `Get-MpPreference`
- [x] Test de détection Defender lancé ; capteur actif ; événement visible dans la chronologie de LAB-W11-01
- [x] Alerte de test visible dans le portail Defender ; statut du test de détection : Terminé (après relance dans cmd)
- [ ] Conformité `CMP-W11-Base` : score de risque machine ≤ Faible — à confirmer
- [x] Quiz D3 : 5/5 (erreur de frappe corrigée à la question 5)

## Hypothèse (Zero Trust)
- Mon hypothèse : l'alerte de test ne changera pas le niveau de risque (faible) → VM conforme, emp01 non bloqué
- À vérifier : gravité de l'alerte → niveau de risque dans Defender → conformité dans Intune

## Difficultés
- Commande du test exécutée dans PowerShell au lieu de cmd → événement vu, mais test non compté (« Incomplet »)
- `Start-Process` tapé dans cmd → commande PowerShell inconnue de cmd ; invite `PS C:\>` = PowerShell, `C:\>` = cmd
- Ne pas télécharger le package d'intégration : la VM est déjà intégrée par Intune

## Ce que j'ai retenu
- Règle ASR = bloque un comportement, même pour un logiciel malveillant inconnu ; toujours commencer en Audit
- Actions ASR : 0 = désactivé, 1 = bloquer, 2 = audit
- Niveau de risque de l'appareil = gravité de l'alerte active la plus élevée
- Zero Trust : détecter → bloquer l'accès (conformité + accès conditionnel) → corriger → rétablir ; Intune n'efface pas un appareil automatiquement

## Prochaine séance
Vérifier l'alerte et le risque ; module D4 : conformité et accès conditionnel
