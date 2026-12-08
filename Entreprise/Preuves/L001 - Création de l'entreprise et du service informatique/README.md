# L001 — Initialisation de NovaDesk

`GLPI` `ITSM` `ITAM` `RBAC` `Debian` `Hyper-V`

## Contexte

NovaDesk est une entreprise fictive servant d'environnement
de simulation professionnelle en administration systèmes,
réseaux, sécurité et support informatique.

Cette première mission consiste à structurer la gestion
informatique du premier bureau de l'entreprise à Paris.

## Environnement technique

| Technologie | Utilisation |
|---|---|
| Windows 11 Pro | Poste d'administration |
| Hyper-V | Virtualisation |
| Debian | Hébergement de GLPI |
| GLPI | Gestion du parc et du support |

## 1. Gestion des utilisateurs

- Création de l'entité NovaDesk.
- Création du bureau PAR-00.
- Création de cinq comptes utilisateurs.
- Configuration des matricules et fonctions.
- Mise en place de la hiérarchie organisationnelle.

![Gestion des utilisateurs](./Captures/01_Utilisateurs.png)

## 2. Gestion des habilitations

Attribution des droits selon les responsabilités
des collaborateurs.

| Profil | Utilisateurs |
|---|---:|
| Self-Service | 3 |
| Technician | 1 |
| Supervisor | 1 |

Séparation du compte administrateur et des comptes
utilisateurs.

## 3. Gestion du parc informatique

- Inventaire de cinq ordinateurs simulés.
- Affectation individuelle des équipements.
- Rattachement des équipements au bureau PAR-00.
- Désignation du groupe responsable de la maintenance.

![Inventaire informatique](./Captures/04_Inventaire.png)

## 4. Gestion des demandes de service

Création d'une demande de mise en service afin d'assurer
la traçabilité des interventions informatiques.

- **Référence :** OUV-ND-001
- **Identifiant GLPI :** 1
- **Type :** Demande
- **Demandeur :** Direction générale
- **Technicienne :** Alice Dubois
- **Groupe responsable :** Support Paris
- **Statut :** En cours — attribué

![Ticket GLPI](./Captures/06_Ticket.png)

## 5. Tests fonctionnels

| Test | Résultat |
|---|---|
| Connexion Self-Service | Réussi |
| Connexion Technician | Réussi |
| Affectation des ordinateurs | Vérifiée |
| Visibilité du ticket par la technicienne | Vérifiée |
| Séparation du compte administrateur | Vérifiée |

## 6. Difficultés rencontrées et corrections

- Distinction entre groupe utilisateur et groupe
  responsable des équipements.
- Adaptation des habilitations aux responsabilités.
- Identification des équipements simulés avant
  leur rapprochement avec les futurs actifs Hyper-V.

## 7. Compétences mobilisées

- Administration GLPI.
- IT Service Management (ITSM).
- IT Asset Management (ITAM).
- Role-Based Access Control (RBAC).
- Gestion des identités et des habilitations.
- Principe du moindre privilège.
- Gestion du support informatique.
- Documentation technique.
- Tests fonctionnels.

## 8. Preuves techniques complémentaires

<details>
<summary>Afficher les captures complémentaires</summary>
### Configuration des habilitations

![Habilitations](./Captures/02_Habilitations.png)

### Organisation du groupe informatique

![Groupe Support Paris](./Captures/03_Groupe_support.png)

### Affectation d'un poste de travail

![Affectation ordinateur](./Captures/05_Affectation_PC.png)

</details>

## Résultat

Mission validée.

L'environnement initial de NovaDesk est opérationnel
pour la gestion des utilisateurs, du parc informatique
et des demandes de service.

La vérification détaillée des permissions Supervisor
reste à approfondir.

## Prochaine mission

L002 — Mise en place de la première infrastructure
réseau avec Cisco Packet Tracer.

Le ticket de mise en service reste ouvert pour assurer
la continuité des interventions.