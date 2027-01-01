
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

L'objectif est de développer des compétences opérationnelles par la pratique, le diagnostic, la résolution d'incidents, l'intégration de systèmes et la documentation technique.

> Les effectifs représentent un scénario pédagogique. Les manipulations sont réalisées dans un environnement de laboratoire à échelle réduite.

## Réalisations techniques majeures

Cette sélection présente les réalisations les plus représentatives des compétences mises en pratique. L'ensemble des missions reste accessible dans le portfolio technique.

| Réalisation | Compétences et résultats |
|---|---|
| [L013 — Intégration de GLPI à Active Directory via LDAPS](./Entreprise/Preuves/L013%20-%20Int%C3%A9grer%20GLPI%20%C3%A0%20Active%20Directory%20via%20LDAPS/README.md) | Intégration Windows–Linux, diagnostic réseau, PKI, certificats, TLS 1.3, authentification sécurisée et migration d'un utilisateur pilote avec conservation de son profil et de son historique GLPI. |
| [L011 — Intégration d'un poste Windows au domaine Active Directory](./Entreprise/Preuves/L011%20-%20Int%C3%A9gration%20d'un%20poste%20Windows%20au%20domaine%20Active%20Directory/README.md) | Déploiement de Windows 11 Entreprise sous Hyper-V, diagnostic et correction d'un incident réseau, jonction au domaine, validation des droits utilisateurs et résolution du ticket GLPI. |
| [L006 — Déménagement du siège et évolution du réseau](./Entreprise/Preuves/L006%20-%20D%C3%A9m%C3%A9nagement%20du%20si%C3%A8ge%20et%20%C3%A9volution%20du%20r%C3%A9seau/README.md) | Segmentation VLAN, trunk, routage inter-VLAN, isolation du réseau invité par ACL et actualisation du parc informatique. |
| [L010 — Administration des identités Active Directory](./Entreprise/Preuves/L010%20-%20Administration%20des%20identit%C3%A9s%20Active%20Directory/README.md) | Structuration des OU, gestion de 15 identités, provisionnement en lot de dix comptes avec PowerShell, contrôle des attributs et séparation des comptes administratifs. |
| [L009 — Déploiement du contrôleur de domaine AD DS et DNS](./Entreprise/Preuves/L009%20-%20D%C3%A9ploiement%20du%20contr%C3%B4leur%20de%20domaine%20AD%20DS%20et%20DNS/README.md) | Installation de Windows Server 2025 sous Hyper-V, création d'une forêt Active Directory, validation des services AD DS, DNS et Kerberos ainsi que des enregistrements A et SRV. |

## Portfolio technique

### [Consulter l'intégralité des missions et des preuves techniques](./Entreprise/Preuves/)

Chaque mission est accompagnée d'une documentation présentant :

- Le contexte métier et les objectifs de l'intervention.
- Les configurations techniques réalisées.
- Les commandes et outils utilisés.
- Les incidents et difficultés rencontrés.
- Les méthodes de diagnostic et les solutions apportées.
- Les tests et résultats obtenus.

Selon les interventions, les preuves comprennent des captures d'écran, des tickets GLPI, des fichiers de configuration, des maquettes réseau, des scripts et des rapports de validation.

## État actuel de l'infrastructure

Les composants suivants ont fait l'objet de configurations et de validations documentées dans le laboratoire.

| Composant | Réalisation |
|---|---|
| GLPI | Gestion des incidents, demandes, utilisateurs et actifs informatiques |
| Cisco Packet Tracer | Simulation du réseau, segmentation VLAN, routage et ACL |
| Hyper-V | Infrastructure de virtualisation et commutateurs virtuels |
| Windows Server 2025 | Contrôleur de domaine AD DS et serveur DNS |
| Active Directory | Organisation des OU, utilisateurs et comptes de service |
| Windows 11 | Poste pilote intégré au domaine |
| Debian | Hébergement de GLPI et administration des services Linux |
| LDAPS | Authentification sécurisée entre GLPI et Active Directory, validée pour un utilisateur pilote |
| PKI et TLS | Création d'une autorité de certification de laboratoire et établissement de la chaîne de confiance |

## Domaines techniques

| Domaine | Technologies et compétences |
|---|---|
| Support IT et ITSM | GLPI, incidents, demandes, inventaire, habilitations, ITIL |
| Réseaux | Cisco IOS, Packet Tracer, IPv4/IPv6, VLAN, routage, DHCP, DNS, VPN |
| Administration systèmes | Windows, Windows Server, Debian, Fedora, Hyper-V |
| Identités et accès | Active Directory, GPO, Entra ID, MFA, RBAC, accès conditionnel |
| Microsoft 365 | Exchange Online, Teams, SharePoint, OneDrive |
| Modern Workplace | Intune, Autopilot, Windows 365, macOS, iOS, Android Enterprise |
| Cybersécurité | PKI, LDAPS, TLS, Microsoft Defender, Purview, BitLocker, LAPS, DLP |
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

NovaDesk complète la préparation et la mise en pratique des compétences associées aux référentiels :

- CompTIA A+
- ITIL
- Cisco CCNA
- Microsoft MD-102
- Microsoft AB-650

## Sécurité et confidentialité

Toutes les manipulations sont réalisées dans des environnements de laboratoire autorisés. Les collaborateurs, les équipements et les données métier de NovaDesk sont fictifs.

Aucun identifiant sensible, mot de passe, jeton d'accès ou secret d'application ne doit être publié.

---

**NovaDesk — Une entreprise fictive, des compétences techniques réelles.**
