# L006 — Déménagement du siège et évolution du réseau

`GLPI` `Gestion de parc` `Cisco Packet Tracer` `VLAN` `802.1Q` `Routage inter-VLAN` `ACL`

## Contexte

NovaDesk transfère son siège de `PAR-00` vers `PAR-01` et accueille dix nouveaux
collaborateurs. La mission couvre la mise à jour du parc dans GLPI, la création
et l'affectation des postes, puis l'évolution de la maquette réseau afin de
segmenter les usages et de sécuriser le réseau invité.

> La fiche pédagogique d'origine porte la référence L008. Dans le parcours
> NovaDesk de ce dépôt, elle est classée comme **L006**.

## Objectifs réalisés

- création du lieu `PAR-01` dans GLPI et conservation de `PAR-00` comme lieu historique ;
- création de dix comptes GLPI et de dix postes `ND-CL06` à `ND-CL15` ;
- rattachement des quinze utilisateurs et quinze postes au lieu `PAR-01` ;
- création du ticket `[ARR-L006] Arrivée des dix recrues à PAR-01` et clôture après acceptation de la solution ;
- mise à jour du changement `[CHG-L008] Déménagement et segmentation du siège`, conservé au statut **Appliqué** ;
- mise en place d'une topologie segmentée avec deux commutateurs, un routeur et trois VLAN ;
- vérification du routage inter-VLAN, de l'isolation du réseau invité et de la tolérance au retrait/rétablissement du VLAN 10 sur le trunk.

## 1. Parc et gestion de services

Le nouveau lieu `PAR-01` correspond au siège NovaDesk, situé à l'Immeuble
Horizon, Paris 13e, plateau 1. Les cinq postes et utilisateurs existants ont
été déplacés depuis `PAR-00`. Les dix recrues ont été ajoutées avec une
affectation individuelle de `ND-CL06` à `ND-CL15`.

| Périmètre | État final |
|---|---|
| Utilisateurs GLPI | 15 actifs au lieu `PAR-01` |
| Postes GLPI | `ND-CL01` à `ND-CL15` au lieu `PAR-01` |
| Support technique | Alice Dubois et groupe Support Paris |
| Ticket d'arrivée | Résolu puis accepté par Léa Martin |
| Changement | `[CHG-L008]` au statut **Appliqué** |

![Lieu PAR-01](./Captures/01_Lieu_PAR-01.png)

![Changement CHG-L008 lié au ticket d'ouverture](./Captures/02_Changement_L001_lie.png)

![Liste des 15 utilisateurs au lieu PAR-01](./Captures/03_Utilisateurs_15_PAR-01.png)

![Liste des 15 postes au lieu PAR-01](./Captures/04_Parc_15_postes_PAR-01.png)

![Exemple d'affectation du poste ND-CL06 à Hugo Perrin](./Captures/05_ND-CL06_affecte_Hugo.png)

## 2. Maquette réseau

La maquette [network_v2.pkt](./network_v2.pkt) reprend l'architecture cible :

- `SW-PAR-01-A` dessert `ND-CL01` à `ND-CL08` ;
- `SW-PAR-01-B` dessert `ND-CL09` à `ND-CL15`, `INVITE-01` et `SRV-DEMO-01` ;
- `R-PAR-01` assure le routage inter-VLAN par sous-interfaces 802.1Q ;
- les deux commutateurs sont reliés par un trunk transportant les VLAN 10, 20 et 30.

| VLAN | Rôle | Réseau | Passerelle | Équipements principaux |
|---:|---|---|---|---|
| 10 | BUREAU | `10.77.0.0/24` | `10.77.0.1` | `ND-CL01` à `ND-CL15` |
| 20 | INVITES | `10.77.20.0/24` | `10.77.20.1` | `INVITE-01` (`10.77.20.101`) |
| 30 | SERVEURS | `10.77.30.0/24` | `10.77.30.1` | `SRV-DEMO-01` (`10.77.30.10`) |

![Topologie réseau finale](./Captures/11_Topologie_finale_PAR-01.png)

![Adressage des sous-interfaces de routage](./Captures/07_Routage_inter-VLAN.png)

![Configuration IPv4 du poste invité](./Captures/06_Configuration_INVITE-01.png)

## 3. Sécurité du réseau invité

Une ACL étendue est appliquée **en entrée** de la sous-interface du VLAN 20.
Elle interdit les flux du réseau invité vers les réseaux BUREAU et SERVEURS,
tout en autorisant le reste du trafic :

```cisco
ip access-list extended INVITES-IN
 deny ip 10.77.20.0 0.0.0.255 10.77.0.0 0.0.0.255
 deny ip 10.77.20.0 0.0.0.255 10.77.30.0 0.0.0.255
 permit ip any any

interface GigabitEthernet0/0.20
 ip access-group INVITES-IN in
```

Le poste invité atteint sa passerelle `10.77.20.1`, mais ne peut pas atteindre
le réseau BUREAU ni le serveur. Cette isolation est vérifiée dans la capture
ci-dessous.

![Test d'isolation du VLAN INVITES](./Captures/08_ACL_INVITE_isolation.png)

## 4. Tests de recette

| Test | Résultat observé |
|---|---|
| Bilal (`ND-CL02`) vers Louis (`ND-CL15`) | Réussi sur le VLAN BUREAU |
| Bilal vers `SRV-DEMO-01` (`10.77.30.10`) | Réussi par routage inter-VLAN |
| `INVITE-01` vers sa passerelle `10.77.20.1` | Réussi |
| `INVITE-01` vers les VLAN BUREAU et SERVEURS | Bloqué par l'ACL |
| Retrait temporaire du VLAN 10 du trunk de `SW-PAR-01-B` | Communication Bilal → Louis en échec |
| Rétablissement du VLAN 10 sur le trunk | Communication Bilal → Louis rétablie |

![Accès au serveur depuis le VLAN BUREAU](./Captures/09_Bilal_serveur_apres_ACL.png)

![Panne de trunk simulée puis rétablissement](./Captures/10_Panne_trunk_et_retablissement.png)

## 5. Validation et traçabilité

Le compte rendu technique et la maquette sont attachés au changement GLPI.
Emma Petit a validé le fonctionnement du réseau BUREAU et l'accès au serveur.
Adam Leroy a validé l'isolation du réseau invité ainsi que le retour au
fonctionnement après le rétablissement du trunk.

![Compte rendu du changement](./Captures/12_Changement_compte_rendu.png)

![Validations fonctionnelles](./Captures/13_Validations_Emma_Adam.png)

![Ticket d'arrivée clôturé](./Captures/15_Ticket_arrivees_cloture.png)

## 6. Préparation de la suite

Le lieu `LYO-01` est créé dans GLPI à titre prévisionnel, sans équipement
déployé. Le réseau cible est `10.88.0.0/24` et le responsable prévu est Karim
Haddad.

![Lieu LYO-01 planifié](./Captures/14_Lieu_LYO-01_planifie.png)

## Livrables

- `network_v2.pkt` : maquette Packet Tracer finale ;
- `Captures/` : preuves GLPI, configurations et tests de recette ;
- `README.md` : synthèse technique de la mission.

## Résultat

Le siège `PAR-01` dispose d'un parc GLPI mis à jour pour quinze collaborateurs
et d'une maquette réseau segmentée, routée et sécurisée. Les tests de
connectivité, d'isolation invité et de restauration du trunk sont concluants.
