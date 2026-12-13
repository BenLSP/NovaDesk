# L009 — Déploiement du contrôleur de domaine AD DS et DNS

`Hyper-V` `Windows Server 2025` `AD DS` `DNS` `Kerberos` `LDAP` `PowerShell` `GLPI`

## Contexte

Le siège NovaDesk `PAR-01` prépare la centralisation des identités et des ouvertures de session Windows. Léa Martin demande la mise en place d’Active Directory. Yann Robert, responsable IT interne, réalise le déploiement et prépare le poste pilote de Bilal Benali pour une future jonction au domaine.

Le **13 décembre 2026**, la L009 met en service le premier contrôleur de domaine. Elle correspond au volet infrastructure de la fiche pédagogique L011 d’origine, désormais répartie entre trois missions (L009 à L011).

![Demande initiale GLPI n°5](./Captures/01_Demande_GLPI_05.png)

## 1. Installation et configuration réseau du serveur

Windows Server 2025 Standard Evaluation avec expérience utilisateur est installé dans Hyper-V. Après les mises à jour, le serveur est raccordé au commutateur interne `NovaDesk-Bureau` et utilise une adresse IPv4 statique.

| Paramètre | Configuration |
|---|---|
| Nom Windows | `ND-SRV01` |
| Site | `PAR-01` |
| Commutateur du lab | `NovaDesk-Bureau` |
| Adresse IPv4 | `10.77.0.10/24` |
| Masque | `255.255.255.0` |
| DHCP | Désactivé |
| Passerelle | Non renseignée sur le LAN isolé |
| DNS préféré | `10.77.0.10` |

```powershell
ipconfig /all
```

![Adressage statique du serveur](./Captures/02_Configuration_IP_ND-SRV01.png)

## 2. Installation des rôles et promotion du serveur

Les rôles AD DS et DNS sont installés depuis le Gestionnaire de serveur. L’assistant de configuration crée une nouvelle forêt avec les paramètres suivants.

| Paramètre | Configuration |
|---|---|
| Domaine racine | `ad.novadesk.test` |
| Nom NetBIOS | `AD` |
| Niveau fonctionnel de la forêt | Windows Server 2016 |
| Niveau fonctionnel du domaine | Windows Server 2016 |
| Serveur DNS | Activé |
| Catalogue global | Activé |
| Délégation DNS | Aucune zone parente dans le lab |

Le niveau fonctionnel 2016 a été choisi pour conserver la possibilité d’intégrer des contrôleurs de domaine Windows Server 2022 et 2025 au cours des missions suivantes. Les contrôles préalables à la promotion sont concluants. L’avertissement de délégation DNS est lié à l’absence de zone parente dans cette nouvelle forêt.

![Vérification des prérequis avant la promotion AD DS](./Captures/03_Prerequis_promotion_AD_DS.png)

## 3. Vérification de la forêt et du domaine

Après le redémarrage, l’ouverture de session avec `AD\Administrateur` réussit. Les propriétés de la forêt et du domaine correspondent à la configuration attendue.

```powershell
whoami

Get-ADDomain | Select-Object DNSRoot, NetBIOSName, DomainMode
Get-ADForest | Select-Object RootDomain, ForestMode
```

![Identité du domaine et niveaux fonctionnels confirmés](./Captures/04_Domaine_et_foret.png)

## 4. Tests des services et du DNS

```powershell
Get-Service NTDS,DNS,Netlogon,KDC
Resolve-DnsName nd-srv01.ad.novadesk.test -Type A
Resolve-DnsName _ldap._tcp.dc._msdcs.ad.novadesk.test -Type SRV
```

| Test | Résultat observé |
|---|---|
| Services NTDS, DNS, Netlogon et KDC | `Running` pour les quatre services |
| Enregistrement DNS de type A | `nd-srv01.ad.novadesk.test` → `10.77.0.10` |
| Enregistrement DNS de type SRV | Cible `nd-srv01.ad.novadesk.test`, port LDAP `389` |

L’enregistrement SRV fournit aux clients du domaine les informations nécessaires à la localisation du contrôleur de domaine.

![Services actifs et enregistrement A](./Captures/05_Services_AD_et_DNS_A.png)

![Enregistrement SRV LDAP](./Captures/06_DNS_SRV_LDAP.png)

## 5. Gestion du parc et suivi GLPI

Le serveur `ND-SRV01` est enregistré dans GLPI sous l’identifiant **17**, au siège `PAR-01`, avec le statut En service. Yann Robert et le groupe Support Paris sont responsables de cet actif d’infrastructure.

![Fiche GLPI de ND-SRV01, actif n°17](./Captures/07_Fiche_GLPI_ND-SRV01.png)

Le ticket **n°5 — Centralisation des identités et des accès Windows** regroupe la demande de Léa Martin, le poste pilote `ND-CL02` et le serveur `ND-SRV01`. Yann y consigne le résultat des vérifications de la L009. Le ticket reste en cours jusqu’à la validation de la jonction au domaine en L011.

![Suivi du ticket n°5 avec les deux actifs associés](./Captures/08_Suivi_GLPI_05.png)

## Résultat et prochaine étape

La forêt `ad.novadesk.test` et le serveur DNS associé sont opérationnels dans le laboratoire. Les tests des services, de l’identité du domaine et des enregistrements A et SRV sont concluants. La L010 portera sur la structuration des unités d’organisation et l’administration des identités. La L011 validera l’intégration d’un poste Windows au domaine.

## Documentation technique

- [Installation d’Active Directory Domain Services — Microsoft Learn](https://learn.microsoft.com/fr-fr/windows-server/identity/ad-ds/deploy/install-active-directory-domain-services--level-100-)
- [Niveaux fonctionnels AD DS — Microsoft Learn](https://learn.microsoft.com/fr-fr/windows-server/identity/ad-ds/active-directory-functional-levels)
