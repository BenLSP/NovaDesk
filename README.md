
# NovaDesk — Du SOHO à la multinationale

**IT Homelab | System & Network Administration | Modern Workplace | Cybersecurity**

![GLPI](https://img.shields.io/badge/GLPI-ITSM%20%26%20ITAM-2563EB)
![Microsoft](https://img.shields.io/badge/Microsoft-365-0078D4)
![Cisco](https://img.shields.io/badge/Cisco-Networking-049FD9)
![Linux](https://img.shields.io/badge/Linux-Debian-FCC624)
![PowerShell](https://img.shields.io/badge/PowerShell-Automation-5391FE)
![Hyper-V](https://img.shields.io/badge/Hyper--V-Virtualization-0078D4)
![Status](https://img.shields.io/badge/Projet-En%20cours-22C55E)

## Présentation

NovaDesk est un projet personnel de laboratoire informatique simulant la création, l'administration, la sécurisation et l'évolution du système d'information d'une entreprise fictive.

L'objectif est de reproduire les problématiques rencontrées par un service informatique, depuis l'ouverture d'un premier bureau de cinq collaborateurs jusqu'à une infrastructure internationale hybride et multisite.

Chaque mission répond à un besoin métier concret et s'appuie sur les configurations, les équipements et les services précédemment mis en place.

Ce projet privilégie la pratique, la résolution de problèmes, l'automatisation et la documentation technique.

> NovaDesk est une entreprise entièrement fictive. Les configurations sont réalisées dans un environnement de laboratoire à échelle réduite.

## Objectifs professionnels

Développer des compétences opérationnelles dans les domaines suivants :

- Support informatique et gestion des incidents.
- Administration systèmes et réseaux.
- Gestion des identités et des habilitations.
- Administration Microsoft 365.
- Gestion moderne des terminaux.
- Sécurité des systèmes et des données.
- Automatisation et scripting.
- Diagnostic et résolution de problèmes.
- Documentation et exploitation informatique.

## Réalisations documentées

Les liens ci-dessous permettent de consulter les configurations réalisées, les résultats obtenus et les preuves techniques associées.

| Mission | Réalisation | Technologies | Documentation |
|---|---|---|---|
| L001 | Initialisation de NovaDesk et structuration du support informatique | GLPI, ITSM, ITAM, RBAC | [Consulter](./Preuves/L001/README.md) |

Cette section est enrichie progressivement avec les réalisations effectivement testées et documentées.

## Évolution de l'entreprise

| Situation initiale | Architecture cible |
|---|---|
| 5 collaborateurs | 5 000 collaborateurs fictifs |
| 5 postes de travail | Parc informatique multiplateforme |
| Un bureau à Paris | Infrastructure internationale |
| Réseau local | Réseau multisite sécurisé |
| Identités locales | Identités hybrides |
| Support de proximité | Support centralisé |
| Infrastructure locale | Infrastructure hybride et cloud |

Les effectifs représentent le scénario métier. Ils ne correspondent pas au volume réel des équipements déployés dans le laboratoire.

## Architecture et évolution technique

```mermaid
flowchart TD
    A["Création de NovaDesk"] --> B["GLPI - Support et inventaire"]
    B --> C["Infrastructure réseau Cisco"]
    C --> D["Hyper-V et Windows Server"]
    D --> E["Active Directory et services réseau"]
    E --> F["Infrastructure multisite"]
    F --> G["Microsoft 365 et collaboration"]
    G --> H["Microsoft Entra ID"]
    H --> I["Microsoft Intune et gestion des terminaux"]
    I --> J["Automatisation et support avancé"]
    J --> K["Cybersécurité et gouvernance"]
    K --> L["Copilot et intelligence artificielle"]
    L --> M["Infrastructure internationale hybride"]
```

Ce schéma représente la trajectoire technique du projet, et non une architecture déjà entièrement déployée.

## Technologies et compétences

Les technologies suivantes constituent le périmètre d'apprentissage du projet. Leur présence dans cette section ne signifie pas qu'elles ont toutes été déployées ou maîtrisées.

### ITSM et gestion du parc informatique

- GLPI
- Gestion des utilisateurs et des groupes
- Gestion des entités et des emplacements
- Inventaire informatique
- Gestion des incidents et des demandes
- Gestion des habilitations et RBAC
- Onboarding et offboarding
- Documentation et base de connaissances

### Réseaux et infrastructure Cisco

- Cisco Packet Tracer
- IPv4 et IPv6
- Subnetting et VLSM
- VLAN et trunks 802.1Q
- STP et EtherChannel
- Routage statique et OSPF
- DHCP et DNS
- ACL et segmentation réseau
- SSH et administration distante
- VPN et infrastructure multisite

### Administration systèmes

- Windows 11
- Windows Server
- Linux et Debian
- Hyper-V
- Active Directory Domain Services
- Unités organisationnelles et groupes
- Group Policy Objects
- Permissions NTFS et SMB
- DFS et réplication
- Sauvegarde et restauration

### Identités et sécurité des accès

- Microsoft Entra ID
- Authentification multifacteur
- Conditional Access
- Privileged Identity Management
- Self-Service Password Reset
- Groupes dynamiques
- Entra Connect Sync et Cloud Sync
- Identités hybrides
- Principe du moindre privilège

### Microsoft 365

- Exchange Online
- Microsoft Teams
- SharePoint Online
- OneDrive
- Gestion des utilisateurs et des licences
- Collaboration interne et externe
- Administration et sécurisation des services

### Modern Workplace et gestion des terminaux

- Microsoft Intune
- Windows Autopilot
- Windows 365
- MDM et MAM
- macOS
- iOS et iPadOS
- Android Enterprise
- BYOD
- Politiques de conformité
- Profils de configuration
- Déploiement d'applications
- Gestion des mises à jour
- Remote Help
- Endpoint Privilege Management

### Cybersécurité et gouvernance

- Microsoft Defender for Endpoint
- Microsoft Defender XDR
- Microsoft Defender for Office 365
- Microsoft Purview
- BitLocker
- Windows LAPS
- Windows Hello for Business
- Attack Surface Reduction
- Application Control
- Data Loss Prevention
- Classification et protection des données
- Audit et eDiscovery

### Automatisation et diagnostic

- PowerShell
- Bash
- Python
- Microsoft Graph
- KQL
- Interfaces en ligne de commande
- Automatisation des tâches administratives
- Analyse des journaux
- Opérations de masse
- Diagnostic et remédiation

### Intelligence artificielle et gouvernance

- Microsoft 365 Copilot
- Copilot Chat
- Copilot Studio
- Microsoft Agent 365
- Microsoft Security Copilot
- Gouvernance des agents
- Gestion des accès et des coûts
- Protection des données utilisées par l'IA

## Environnement de laboratoire

| Composant | Utilisation |
|---|---|
| Windows 11 Pro | Poste principal d'administration |
| Intel Core i5-12600K | Processeur de l'environnement hôte |
| 32 Go de RAM | Exécution des machines virtuelles |
| 500 Go de stockage | Espace dédié au laboratoire |
| Hyper-V | Virtualisation des infrastructures |
| Debian | Hébergement de GLPI et services Linux |
| GLPI | Gestion du parc et du support informatique |
| Cisco Packet Tracer | Simulation des infrastructures réseau |
| Microsoft 365 | Administration des services cloud |
| Fedora | Environnement Linux complémentaire |
| MacBook | Administration et tests macOS |
| Android et iOS | Tests de gestion des terminaux mobiles |

Les ressources virtuelles sont mobilisées progressivement selon les besoins techniques.

Les fonctionnalités nécessitant des licences spécifiques, du matériel supplémentaire ou des prérequis particuliers sont testées lorsque les conditions le permettent. À défaut, leurs limites et leur conception sont documentées.

## Méthodologie

Chaque intervention suit un processus inspiré des pratiques professionnelles.

```mermaid
flowchart LR
    A["Besoin métier"] --> B["Analyse"]
    B --> C["Configuration"]
    C --> D["Tests"]
    D --> E{"Résultat conforme ?"}
    E -->|Non| F["Diagnostic et correction"]
    F --> D
    E -->|Oui| G["Documentation"]
    G --> H["Validation"]
```

La démarche comprend :

1. Analyse du besoin et des prérequis.
2. Identification des contraintes techniques.
3. Conception de la solution.
4. Configuration dans le laboratoire.
5. Tests fonctionnels et vérification des accès.
6. Diagnostic et correction des anomalies.
7. Documentation des résultats.
8. Mise à jour de l'infrastructure et de l'inventaire.

Les procédures de retour arrière sont documentées lorsque les interventions le nécessitent.

## Documentation et preuves techniques

Les réalisations sont documentées à travers différents supports :

- Captures d'écran ciblées.
- Configurations réseau.
- Fichiers Cisco Packet Tracer.
- Scripts d'automatisation.
- Exports de configuration.
- Plans d'adressage IP.
- Schémas d'architecture.
- Tickets GLPI.
- Procédures techniques.
- Rapports de diagnostic.
- Résultats des tests fonctionnels.

Chaque mission dispose de sa propre documentation, avec son contexte, ses objectifs, les actions réalisées, les résultats obtenus et les compétences mobilisées.

Les preuves sont sélectionnées afin de privilégier la lisibilité et la pertinence technique plutôt que la quantité.

## Organisation du dépôt

```text
NovaDesk/
├── README.md
│
├── Données-tests/
│   └── Données métier fictives
│
├── Réseau/
│   └── Maquettes et configurations réseau
│
└── Preuves/
    └── L001/
        ├── README.md
        └── Captures/
```

L'arborescence évolue progressivement avec l'intégration de nouveaux services, scripts, exports et documents techniques.

## Validation des réalisations

Afin de distinguer la pratique effective de la préparation théorique, les résultats peuvent être identifiés selon différents statuts.

| Statut | Signification |
|---|---|
| Validé | Configuration effectuée et résultat vérifié |
| Simulation | Résultat obtenu dans un environnement simulé |
| En cours | Configuration ou tests en cours |
| Documenté | Solution étudiée et documentée sans déploiement |
| Bloqué | Prérequis technique, matériel ou licence manquant |

Une technologie n'est pas considérée comme maîtrisée uniquement parce qu'elle figure dans le périmètre du projet.

## Certifications et développement professionnel

Le projet NovaDesk contribue à la préparation et à la mise en pratique des connaissances associées aux certifications et référentiels suivants :

- Cisco CCNA
- Microsoft MD-102 — Endpoint Administrator
- Microsoft AB-650
- CompTIA A+
- ITIL

Le projet constitue un environnement complémentaire de pratique et ne remplace pas les examens officiels de certification.

## Sécurité et confidentialité

Toutes les manipulations sont réalisées dans des environnements de laboratoire autorisés.

Les collaborateurs, les équipements et les données métier de NovaDesk sont fictifs.

Aucun mot de passe, jeton API, secret d'application, certificat privé, clé de récupération ou autre information sensible ne doit être publié dans ce dépôt.

## Finalité du projet

Construire progressivement une infrastructure informatique cohérente, administrable, sécurisée et documentée, tout en développant une autonomie croissante dans la résolution de problématiques techniques.

NovaDesk a vocation à démontrer des compétences pratiques à travers des réalisations vérifiables, plutôt qu'une simple liste de connaissances théoriques.

---

**NovaDesk — Une entreprise fictive, des compétences techniques réelles.**
