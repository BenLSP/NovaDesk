# NovaDesk — Du SOHO à la multinationale

**Homelab IT | Administration systèmes et réseaux | Modern Workplace | Cybersécurité**

![Missions](https://img.shields.io/badge/Missions-92-2563eb)
![Étapes](https://img.shields.io/badge/%C3%89tapes-14-2563eb)
![Type](https://img.shields.io/badge/Projet-Homelab-475569)
![Microsoft](https://img.shields.io/badge/Microsoft-365-0078D4)
![Cisco](https://img.shields.io/badge/Cisco-Packet%20Tracer-049fd9)

## Présentation du projet

NovaDesk est mon projet personnel de laboratoire informatique. Son objectif est de concevoir, déployer, administrer, sécuriser et faire évoluer le système d'information d'une entreprise fictive, depuis un petit bureau de cinq personnes (SOHO — *Small Office / Home Office*) jusqu'à une multinationale de 5 000 collaborateurs.

Le projet repose sur **92 missions progressives réparties en 14 étapes de croissance**. Contrairement à une série de laboratoires indépendants, chaque mission répond à un nouveau besoin métier et s'appuie sur l'infrastructure, les identités, les données et les procédures des étapes précédentes.

Je me place dans le rôle du service informatique de NovaDesk : support aux utilisateurs, administration des systèmes et des réseaux, gestion des identités et des postes de travail, automatisation, sécurité et gouvernance des services cloud.

| Situation initiale | Architecture cible fictive |
| --- | --- |
| 5 collaborateurs | 5 000 collaborateurs |
| 5 postes de travail | 5 000 postes de travail |
| 1 bureau à Paris | 5 sites dans 4 pays |
| Organisation locale | Système d'information hybride et multisite |
| Support de proximité | Support central et équipes IT locales |

> **Périmètre :** les effectifs et les sites représentent le scénario pédagogique. Les manipulations sont effectuées sur un pilote de laboratoire de taille réduite, et non sur une infrastructure de production de 5 000 postes.

## Évolution de l'infrastructure

```mermaid
flowchart TD
    A[SOHO - 5 collaborateurs] --> B[Réseau local et segmentation]
    B --> C[Windows Server et Active Directory]
    C --> D[Infrastructure multisite et accès distant]
    D --> E[Microsoft 365 et collaboration]
    E --> F[Identité hybride et Microsoft Entra ID]
    F --> G[Intune et gestion multiplateforme]
    G --> H[Standardisation et support avancé]
    H --> I[Purview et Defender]
    I --> J[Copilot et gouvernance des agents]
    J --> K[Multinationale - cible fictive de 5 000 collaborateurs]
```

L'infrastructure est progressivement étendue de Paris à Lyon, puis à Genève, Montréal et Singapour. Les documents créés dans le petit bureau servent ensuite aux exercices de migration vers le serveur de fichiers, à la collaboration Microsoft 365, à la protection des données et, enfin, à la gouvernance de l'intelligence artificielle.

## Feuille de route — 92 missions

| Étape | Évolution de NovaDesk | Effectif cible | Missions | Périmètre technique |
| :---: | --- | ---: | --- | --- |
| 01 | Création du bureau | 5 | L001–L004 | Inventaire, droits, support, restauration |
| 02 | Premières embauches | 15 | L005–L008 | LAN, IPv4, VLSM, VLAN, trunks, STP, LACP |
| 03 | Création du service informatique | 50 | L009–L013 | Hyper-V, AD DS, DNS, SMB, NTFS, GPO, délégation |
| 04 | Ouverture de Lyon et télétravail | 120 | L014–L024 | Réplication AD, DHCP, DFS, routage, VPN, sauvegarde |
| 05 | Messagerie commune | 250 | L025–L031 | Microsoft 365, Entra ID, MFA, Exchange Online |
| 06 | Collaboration et partenaires | 400 | L032–L036 | Teams, SharePoint, OneDrive, invités, sauvegarde cloud |
| 07 | Unification des identités | 600 | L037–L040 | Accès conditionnel, PIM, SSPR, synchronisation hybride |
| 08 | Déploiement moderne des postes | 900 | L041–L047 | Intune, conformité, Windows Autopilot |
| 09 | Acquisition de la filiale de Genève | 1 200 | L048–L053 | macOS, iOS/iPadOS, Android Enterprise, BYOD, MAM |
| 10 | Standardisation du parc | 1 800 | L054–L062 | BitLocker, LAPS, applications, mises à jour, Windows 365 |
| 11 | Support central et équipes IT locales | 2 500 | L063–L072 | RBAC, Intune avancé, PowerShell, Graph, diagnostic |
| 12 | Ouverture de Montréal | 3 500 | L073–L080 | Microsoft Purview, DLP, classification, audit, eDiscovery |
| 13 | Incident de sécurité coordonné | 4 500 | L081–L084 | Defender for Endpoint, Defender XDR, sécurité de la messagerie |
| 14 | Ouverture de Singapour | 5 000 | L085–L092 | Microsoft 365 Copilot, Copilot Studio, Agent 365, Security Copilot |

## Technologies et compétences travaillées

| Domaine | Technologies et fonctionnalités au programme |
| --- | --- |
| Réseaux Cisco | Packet Tracer, IPv4/IPv6, VLSM, VLAN, 802.1Q, STP, EtherChannel/LACP, SSH, OSPF, routes statiques, ACL, Wi-Fi |
| Systèmes et virtualisation | Hyper-V, Windows 11, Windows Server, AD DS, OU, GPO, DNS, DHCP, DFS, SMB, permissions NTFS, réplication, sauvegarde et restauration |
| Identités et accès (IAM) | Microsoft Entra ID, MFA, Conditional Access, SSPR, PIM, unités administratives, groupes dynamiques, Entra Connect Sync / Cloud Sync |
| Microsoft 365 | Exchange Online, Outlook, Teams, SharePoint Online, OneDrive, Microsoft 365 Backup, gestion des licences et des services |
| Gestion des terminaux (UEM/MDM/MAM) | Microsoft Intune, Windows Autopilot, Windows 365 Cloud PC, macOS, iOS/iPadOS, Android Enterprise, BYOD, profils de configuration et conformité |
| Gestion avancée des postes | Remote Help, Endpoint Privilege Management, Enterprise App Management, Cloud PKI, Microsoft Tunnel for MAM, Endpoint Analytics, Remediations |
| Sécurité des terminaux | BitLocker, Windows Hello for Business, Windows LAPS, Microsoft Defender Antivirus, ASR, App Control, Defender for Endpoint |
| Sécurité et gouvernance des données | Microsoft Purview, étiquettes de confidentialité, DLP, rétention, audit, eDiscovery, Defender for Office 365, Defender XDR |
| Automatisation et diagnostic | PowerShell, Microsoft Graph, KQL, opérations de masse, rapports, journaux, investigation et remédiation |
| Intelligence artificielle | Microsoft 365 Copilot, Copilot Chat, Copilot Studio, Agent Registry, Entra Agent ID, Agent 365, Security Copilot, gouvernance des accès et des coûts |
| Support et exploitation IT | Inventaire, tickets, gestion des demandes et incidents, onboarding/offboarding, documentation, recette technique, retour arrière |

## Environnement de laboratoire

Le pilote est dimensionné pour un ordinateur hôte disposant de **32 Go de RAM et de 500 Go de stockage disponible**. Les machines virtuelles sont activées en fonction des besoins des missions.

- **Hyper-V** : contrôleurs de domaine DC1/DC2, serveur de fichiers FS1, postes clients Windows, routeurs et machines temporaires de synchronisation ou de déploiement.
- **Cisco Packet Tracer** : conception, simulation et validation du réseau Cisco. Le réseau simulé est distinct du réseau réellement exécuté dans Hyper-V.
- **Microsoft 365** : tenant de laboratoire et services accessibles selon les licences disponibles.
- **Terminaux physiques** : Mac et deux appareils mobiles, selon leur compatibilité et les conditions d'inscription.

Les fonctionnalités soumises à des licences spécifiques, à du matériel spécialisé ou à des programmes d'inscription professionnels sont testées uniquement lorsque les prérequis sont réunis. À défaut, leur conception et leurs limites peuvent être documentées sans prétendre à un déploiement effectif.

## Méthodologie et documentation

Chaque mission suit une démarche proche d'une intervention informatique en entreprise :

1. Identifier le besoin métier et les prérequis techniques.
2. Concevoir ou modifier l'infrastructure existante.
3. Configurer les services dans un environnement de test.
4. Vérifier le fonctionnement, les droits autorisés et interdits, et les scénarios de panne pertinents.
5. Documenter les résultats, les limites et les procédures de retour arrière.
6. Mettre à jour l'inventaire, les schémas et les procédures avant de poursuivre la croissance de NovaDesk.

Les éléments destinés au portfolio sont les schémas réseau versionnés, les plans IP, les configurations, les scripts, les matrices de droits, les tickets, les procédures et les captures de tests anonymisées.

### Organisation documentaire envisagée

```text
NovaDesk/
├── README.md
├── inventaire/       # Équipements, utilisateurs fictifs et sites
├── decisions/        # Architecture, plan IP et choix techniques
├── procedures/       # Support, déploiement et récupération
├── donnees-test/     # Documents métier fictifs
└── preuves/          # Dossiers L001 à L092 : résultats et justificatifs
```

Cette organisation est une proposition de publication fondée sur le carnet du projet ; les dossiers seront alimentés selon l'avancement réel.

## Suivi de l'avancement

Les 92 missions constituent le parcours prévu. Le statut de chaque résultat est renseigné au fil des tests :

| Statut | Signification |
| --- | --- |
| Réalisé | Manipulation effectuée et résultat vérifié |
| Simulation | Résultat obtenu dans un simulateur ou un scénario identifié |
| Préparé | Conception ou procédure documentée, sans déploiement |
| Bloqué | Prérequis, matériel, accès ou licence manquant |

Aucun résultat n'est considéré comme acquis uniquement parce qu'il figure dans le programme. Les preuves publiées permettent de distinguer les compétences pratiquées des fonctionnalités étudiées ou préparées.

## Validation finale du projet

La recette finale vise à relier les différentes briques du système d'information autour de six parcours métier :

- L'arrivée d'un collaborateur, de la création de son identité à la mise à disposition d'un poste conforme.
- La collaboration sécurisée avec un partenaire externe et le retrait de ses accès.
- L'accès aux ressources depuis une agence distante ou en télétravail.
- La détection, l'investigation et le traitement d'un incident de sécurité simulé.
- La restauration d'une donnée et la vérification de son intégrité et de ses permissions.
- L'utilisation d'un agent IA dans le respect des droits, de la gouvernance et du suivi des coûts.

## Objectifs professionnels

Ce projet s'inscrit dans ma montée en compétences vers les métiers du support informatique, de l'administration systèmes et réseaux et de l'administration Microsoft 365 / Modern Workplace.

Le parcours est notamment conçu pour mettre en pratique des connaissances liées aux certifications **Cisco CCNA**, **Microsoft MD-102** et **Microsoft AB-650**, ainsi qu'aux fondamentaux CompTIA A+ et aux pratiques ITIL. Il ne constitue pas une validation officielle de ces certifications.

## Sécurité et confidentialité

NovaDesk est une entreprise fictive. Les exercices sont menés dans des environnements de laboratoire autorisés et utilisent des données de test. Les informations personnelles, mots de passe, jetons, clés de récupération, identifiants sensibles et autres secrets ne sont pas destinés à être publiés dans ce dépôt.

---

**NovaDesk — 92 missions, 14 étapes, un seul système d'information.**
