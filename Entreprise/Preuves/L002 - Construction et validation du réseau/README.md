# L002 — Construire et tester le LAN des cinq fondateurs

`Cisco Packet Tracer` `Cisco IOS` `IPv4` `ARP` `ICMP` `GLPI` `ITSM`

## Contexte

NovaDesk est une entreprise fictive servant d'environnement de simulation
professionnelle en administration systèmes, réseaux, sécurité et support.

Cette mission couvre la mise en service du LAN du bureau de Paris
(`PAR-00`), la recette réseau, une simulation de panne et la préparation
d'une décision d'accès documentaire dans GLPI.

## Environnement technique

| Technologie | Utilisation |
|---|---|
| Cisco Packet Tracer | Conception et simulation du LAN |
| Cisco 2960 | Switch d'accès `SW-PAR-00` |
| PC-PT | Cinq postes `ND-CL01` à `ND-CL05` |
| Cisco IOS | Contrôle des interfaces et de la table MAC |
| GLPI | Suivi de la demande `OUV-ND-001` |
| Données-tests | Préparation des dossiers métier fictifs |

## 1. Topologie et câblage

Le LAN attendu utilise un switch Cisco 2960 nommé `SW-PAR-00` et cinq
postes, reliés par des câbles cuivre droits dans l'ordre suivant :

| Poste | Collaborateur | IPv4 | Port attendu |
|---|---|---|---|
| `ND-CL01` | Léa Martin | `10.77.0.101` | `Fa0/1` |
| `ND-CL02` | Bilal Benali | `10.77.0.102` | `Fa0/2` |
| `ND-CL03` | Chloé Bernard | `10.77.0.103` | `Fa0/3` |
| `ND-CL04` | Yann Robert | `10.77.0.104` | `Fa0/4` |
| `ND-CL05` | Alice Dubois | `10.77.0.105` | `Fa0/5` |

La topologie et les cinq postes sont présents. `show interfaces status`
montre `Fa0/1` à `Fa0/6` en état connecté. La correspondance explicite
entre chaque PC et son port reste à capturer.

![Topologie réseau](./Captures/01_Topologie.png)

## 2. Configuration IPv4

Le réseau est `10.77.0.0/24`. Toutes les adresses sont statiques avec le
masque `255.255.255.0`. La passerelle et le DNS restent vides à cette
étape ; `10.77.0.1` est réservée à une future passerelle du siège.

Les captures confirment directement `.101` et `.105` avec passerelle et
DNS à `0.0.0.0`. Les hôtes `.102`, `.103` et `.104` sont joignables
par ICMP, mais leurs écrans de configuration restent à joindre.

![Configuration IPv4 de ND-CL01](./Captures/02_IP_ND-CL01.png)

## 3. Vérification du trafic et simulation de coupure

La recette attend :

- depuis `ND-CL02`, des pings vers `10.77.0.105` et `10.77.0.103` ;
- `show interfaces status` et `show mac address-table` sur le switch ;
- une capture Simulation avec ARP et ICMP, montrant l'ARP avant l'ICMP ;
- dans une copie de la maquette, le débranchement de `ND-CL02`, l'échec
  du ping de Bilal, la continuité Léa vers Alice, la reconnexion sur
  `Fa0/2` et le ping rétabli.

| Test capturé | Résultat |
|---|---|
| Ping vers `.102`, `.103` et `.104` | Réussi — 4 réponses sur 4 |
| Ping vers `.105` | Réussi — 4 réponses sur 4 |
| Table MAC | Six entrées dynamiques sur `Fa0/1` à `Fa0/6` |

![État des interfaces](./Captures/03_Interfaces_switch.png)

![Pings vers les postes](./Captures/04_Pings_102_104.png)

![Ping vers ND-CL05](./Captures/06_Ping_105.png)

La capture ARP/ICMP en mode Simulation et les preuves avant, pendant et
après coupure sont encore absentes. Le ping vers `.105` lancé depuis le
switch a échoué, mais aucune interface VLAN de gestion n'est montrée : ce
test ne démontre pas une panne. Le ping depuis un poste du LAN réussit.

## 4. Décision d'accès documentaire dans GLPI

La décision à faire approuver dans le suivi du ticket `OUV-ND-001` est
préparée dans L002. Son application technique dans Active Directory et sur
les partages réseau intervient dans une mission ultérieure dédiée.

| Collaborateur | Droit Modification | Aucun accès |
|---|---|---|
| Léa Martin | Accounting, CEO, IT-Support, Sales, Shared, Technical | — |
| Chloé Bernard | Accounting, Shared | CEO, IT-Support, Sales, Technical |
| Bilal Benali | Sales, Shared | Accounting, CEO, IT-Support, Technical |
| Alice Dubois | IT-Support, Shared | Accounting, CEO, Sales, Technical |
| Yann Robert | Technical, Shared | Accounting, CEO, IT-Support, Sales |

Les dossiers de test sont `Accounting`, `CEO`, `IT-Support`,
`Sales`, `Shared` et `Technical`, avec un fichier fictif dans chacun.
La convention inscrite au ticket est : postes `ND-CLxx`, serveurs
`ND-SRVxx`, comptes `prenom.nom`.

La première partie de la clôture est la proposition de politique d'accès
dans le ticket. Elle reprend la matrice, l'absence d'accès aux autres
dossiers et les conventions de nommage.

![Proposition de politique d'accès dans GLPI](./Captures/08_Politique_acces_GLPI.png)

## 5. Validation et documentation

Le ticket doit contenir le réseau `10.77.0.0/24`, le nom
`SW-PAR-00`, les pings avant/pendant/après coupure, la référence
`Network.pkt`, la décision d'accès approuvée et les captures de
topologie et de l'état rétabli.

Le fichier [Network.pkt](./Network.pkt) est inclus dans ce dossier. Il est
repris et agrandi dans [L006](../L006%20-%20Déménagement%20du%20siège%20et%20évolution%20du%20réseau/README.md).

La seconde partie de la clôture confirme l'approbation de Léa, le compte
rendu technique d'Alice, l'ajout de `Network.pkt` et l'acceptation de la
solution. Cette approbation clôt le ticket `OUV-ND-001`. Les scénarios ARP/ICMP et de coupure y sont documentés comme
réalisés ; les captures Packet Tracer directes restent néanmoins les
preuves techniques les plus utiles à conserver.

![Validation et clôture dans GLPI](./Captures/09_Validation_cloture_GLPI.png)

## 6. Compétences mobilisées

- Conception et câblage d'un LAN Cisco.
- IPv4 statique et masque `/24`.
- Cisco IOS, table MAC, ARP et ICMP.
- Diagnostic d'une panne de couche physique.
- Tests de connectivité et remise en service.
- IT Service Management avec GLPI.
- Principe du moindre privilège et matrice d'accès.
- Documentation technique.

## 7. Preuves techniques complémentaires

<details>
<summary>Afficher les captures complémentaires</summary>

### Configuration IPv4 de l'hôte en .105

![Configuration IPv4 en .105](./Captures/05_IP_105.png)

### Table MAC du switch

![Table MAC](./Captures/07_Table_MAC.png)

</details>

## Résultat

La maquette, le fichier Packet Tracer et les tests ICMP conservés
démontrent un LAN IPv4 fonctionnel entre les hôtes testés. La décision
d'accès et la demande GLPI font partie intégrante de la mission.

Le suivi GLPI constitue désormais la preuve de la validation métier et de
l'acceptation de la solution. Pour une preuve technique exhaustive, il reste
à ajouter les captures ARP/ICMP, le scénario de coupure et de rétablissement,
les écrans IPv4 de `.102` à `.104` et l'association PC/port.

## Prochaine mission

L003 — Traitement du premier ticket client NovaDesk.

Le ticket `OUV-ND-001` est clôturé après l'approbation de la solution
par Léa Martin.

