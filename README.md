# NovaDesk — Du SOHO à la multinationale

**IT Homelab | Support IT | System & Network Administration | Modern Workplace**

![GLPI](https://img.shields.io/badge/ITSM-GLPI-2563EB)
![Microsoft](https://img.shields.io/badge/Microsoft-365-0078D4)
![Cisco](https://img.shields.io/badge/Network-Cisco-049FD9)
![Linux](https://img.shields.io/badge/Linux-Debian-FCC624)
![PowerShell](https://img.shields.io/badge/Scripting-PowerShell-5391FE)
![Hyper-V](https://img.shields.io/badge/Virtualization-Hyper--V-0078D4)

## Présentation

NovaDesk est un projet personnel de laboratoire informatique reproduisant la création, l'administration, la sécurisation et l'évolution du système d'information d'une entreprise fictive, depuis un bureau de cinq collaborateurs jusqu'à une infrastructure internationale de 5 000 collaborateurs.

Chaque mission répond à un besoin métier et s'appuie sur les configurations, les équipements et les services des missions précédentes.

L'objectif est de développer des compétences opérationnelles par la pratique, le diagnostic, la résolution d'incidents et la documentation technique.

> Les effectifs représentent un scénario pédagogique. Les manipulations sont réalisées dans un environnement de laboratoire à échelle réduite.

## Réalisations techniques

Les réalisations ci-dessous sont documentées par des configurations, tests et captures. Elles se distinguent des objectifs d'apprentissage et de l'architecture cible présentés plus loin dans ce README.
- [L011 — Intégration d'un poste Windows au domaine Active Directory](./Entreprise/Preuves/L011%20-%20Int%C3%A9gration%20d'un%20poste%20Windows%20au%20domaine%20Active%20Directory/README.md) : déploiement de Windows 11 Entreprise sous Hyper-V, diagnostic et correction d’un incident réseau, jonction au domaine, organisation du poste dans une OU, validation de l’authentification et des droits utilisateur standard, actualisation du parc et résolution du ticket GLPI.
- [L010 — Administration des identités Active Directory](./Entreprise/Preuves/L010%20-%20Administration%20des%20identit%C3%A9s%20Active%20Directory/README.md) : structuration des OU, gestion de 15 identités, provisionnement en lot de dix comptes à partir d’une demande GLPI et d’un canevas PowerShell, contrôle des attributs et séparation des comptes administratifs.
- [L009 — Déploiement du contrôleur de domaine AD DS et DNS](./Entreprise/Preuves/L009%20-%20D%C3%A9ploiement%20du%20contr%C3%B4leur%20de%20domaine%20AD%20DS%20et%20DNS/README.md) : installation de Windows Server 2025 sous Hyper-V, création de la forêt `ad.novadesk.test`, validation des services AD DS, DNS et Kerberos ainsi que des enregistrements DNS A et SRV, et suivi du serveur dans GLPI.
- [L008 — Diagnostic d’un échec de résolution DNS](./Entreprise/Preuves/L008%20-%20Diagnostic%20d%E2%80%99un%20%C3%A9chec%20de%20r%C3%A9solution%20DNS/README.md) : diagnostic réseau avec PowerShell, DNS, TCP et HTTP, isolation de la cause d'un échec de résolution et traitement du ticket GLPI.
- [L007 — Inventaire PowerShell et contrôle du parc GLPI](./Entreprise/Preuves/L007%20-%20Inventaire%20PowerShell%20et%20contr%C3%B4le%20du%20parc%20GLPI/README.md) : inventaire matériel et système avec PowerShell, interrogation CIM, contrôle des volumes et vérification de l'unicité des actifs dans GLPI.
- [L006 — Déménagement du siège et évolution du réseau](./Entreprise/Preuves/L006%20-%20D%C3%A9m%C3%A9nagement%20du%20si%C3%A8ge%20et%20%C3%A9volution%20du%20r%C3%A9seau/README.md) : mise à jour du parc dans GLPI, segmentation VLAN, routage inter-VLAN et isolation du réseau invité par ACL.
- [L003 — Traitement d'une demande utilisateur](./Entreprise/Preuves/L003%20-%20Traitement%20d'une%20demande%20utilisateur/README.md) : traitement d'un ticket GLPI, diagnostic documentaire et test de restauration contrôlé.
- [L005 — Vérification technique de l'intégrité documentaire](./Entreprise/Preuves/L005%20-%20V%C3%A9rification%20technique%20de%20l'int%C3%A9grit%C3%A9%20documentaire/README.md) : recette CMD reproductible avec comparaison binaire et contrôle SHA-256.
- [L001 — Création de l'entreprise et du service informatique](./Entreprise/Preuves/L001%20-%20Cr%C3%A9ation%20de%20l'entreprise%20et%20du%20service%20informatique/README.md) et [L002 — Construction et validation du réseau](./Entreprise/Preuves/L002%20-%20Construction%20et%20validation%20du%20r%C3%A9seau/README.md) : fondations GLPI, inventaire et LAN Cisco documenté.

## Portfolio technique

### [Consulter les missions et les preuves techniques](./Entreprise/Preuves/)

Chaque mission est accompagnée d'une documentation présentant le contexte métier, les configurations, les commandes, les tests, les difficultés rencontrées et les résultats obtenus.

Selon les interventions, les preuves comprennent des captures d'écran, des tickets GLPI, des fichiers de configuration, des maquettes réseau, des scripts et des rapports de validation.

## Domaines techniques

| Domaine | Technologies et compétences |
|---|---|
| Support IT et ITSM | GLPI, incidents, demandes, inventaire, habilitations, ITIL |
| Réseaux | Cisco IOS, Packet Tracer, IPv4/IPv6, VLAN, routage, DHCP, DNS, VPN |
| Administration systèmes | Windows, Windows Server, Debian, Fedora, Hyper-V |
| Identités et accès | Active Directory, GPO, Entra ID, MFA, RBAC, accès conditionnel |
| Microsoft 365 | Exchange Online, Teams, SharePoint, OneDrive |
| Modern Workplace | Intune, Autopilot, Windows 365, macOS, iOS, Android Enterprise |
| Cybersécurité | Microsoft Defender, Purview, BitLocker, LAPS, DLP |
| Automatisation | PowerShell, Bash, Python, CMD, Microsoft Graph, KQL |
| Intelligence artificielle | Microsoft 365 Copilot, Copilot Studio, gouvernance des agents |

Ces technologies constituent le périmètre pédagogique du projet. Les missions documentées permettent de distinguer les compétences effectivement pratiquées des objectifs d'apprentissage.

## Trajectoire de l'infrastructure

```mermaid
flowchart TD
    A["SOHO - Premier bureau"] --> B["GLPI - Support et inventaire"]
    B --> C["Infrastructure réseau Cisco"]
    C --> D["Hyper-V et Windows Server"]
    D --> E["Active Directory et services réseau"]
    E --> F["Infrastructure multisite"]
    F --> G["Microsoft 365 et Entra ID"]
    G --> H["Intune et Modern Workplace"]
    H --> I["Automatisation et cybersécurité"]
    I --> J["Copilot et gouvernance"]
    J --> K["Infrastructure internationale hybride"]
```

Ce schéma représente l'architecture cible et la trajectoire pédagogique du projet.

## Méthodologie

```mermaid
flowchart LR
    A["Analyse du besoin"] --> B["Configuration"]
    B --> C["Tests"]
    C --> D{"Conforme ?"}
    D -->|Non| E["Diagnostic et correction"]
    E --> C
    D -->|Oui| F["Documentation"]
    F --> G["Validation"]
```

- Analyse des besoins métier et des contraintes techniques.
- Configuration et administration des services.
- Gestion des incidents et des demandes dans GLPI.
- Tests fonctionnels, tests négatifs et contrôle des accès.
- Diagnostic, correction et validation des solutions.
- Documentation des résultats et des limites rencontrées.
- Versionnement des preuves techniques avec Git.

## Environnement de laboratoire

| Composant | Utilisation |
|---|---|
| Windows 11 Pro | Poste principal d'administration |
| Intel Core i5-12600K / 32 Go RAM | Infrastructure de virtualisation |
| 500 Go de stockage dédié | Machines virtuelles et données de laboratoire |
| Hyper-V | Virtualisation des systèmes |
| Windows Server 2025 | Contrôleur de domaine AD DS et DNS (`ND-SRV01`) |
| Debian / Fedora | Administration Linux |
| GLPI | Gestion du parc et du support informatique |
| Cisco Packet Tracer | Simulation réseau |
| Microsoft 365 | Environnement cloud |
| MacBook / Android / iOS | Tests multiplateformes |

Les ressources sont mobilisées selon les besoins des missions et les prérequis matériels et logiciels.

## Organisation du dépôt

- [Missions et preuves techniques](./Entreprise/Preuves/)
- [Données métier fictives](./Entreprise/Donn%C3%A9es-tests/)
- [Environnement de sauvegarde pédagogique](./Entreprise/BackUp/)

## Certifications et développement professionnel

NovaDesk complète la préparation et la mise en pratique des compétences associées aux référentiels CompTIA A+, ITIL, Cisco CCNA, Microsoft MD-102 et Microsoft AB-650.

## Sécurité et confidentialité

Toutes les manipulations sont réalisées dans des environnements de laboratoire autorisés. Les collaborateurs, les équipements et les données métier de NovaDesk sont fictifs.

Aucun identifiant sensible, mot de passe, jeton d'accès ou secret d'application ne doit être publié.

---

**NovaDesk — Une entreprise fictive, des compétences techniques réelles.**
