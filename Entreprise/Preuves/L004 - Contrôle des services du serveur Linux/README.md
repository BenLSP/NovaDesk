# L004 — Valider l'instance GLPI existante

GLPI · Debian 13 · Apache · MariaDB · ITSM · VM

## Contexte

NovaDesk utilise déjà une instance GLPI mise en place avant le parcours. Elle a permis de gérer les utilisateurs, les équipements et les tickets des missions précédentes.

Cette mission valide le bon fonctionnement de l'instance existante sans la réinstaller. L'ancien exercice Git initialement prévu en L004 est couvert par l'utilisation continue du dépôt Git pour les preuves L001 à L003.

## Environnement technique

| Technologie | Utilisation |
|---|---|
| Debian GNU/Linux 13 | Système de la VM srv-glpi-01 |
| GLPI 12.0.3 | Gestion du parc et du support |
| Apache | Service web de GLPI |
| MariaDB | Base de données de GLPI |
| Hyper-V | Hébergement de la machine virtuelle |
| SSH | Vérification des services système |

## 1. Accès au tableau de bord GLPI

L'accès au tableau de bord est fonctionnel avec un compte Super-Admin de l'entité NovaDesk. Le parc contient les cinq ordinateurs du bureau PAR-00 et les deux tickets traités lors des missions précédentes.

![Tableau de bord GLPI](./Captures/01_Tableau_de_bord_GLPI.png)

## 2. Vérification des services Debian

Depuis la VM srv-glpi-01, les services nécessaires ont été vérifiés avec la commande suivante :

    systemctl is-active apache2 cron mariadb

Les trois services retournent active. L'interface réseau de la VM est également levée.

![Services Debian actifs](./Captures/02_Services_Debian_actifs.png)

## 3. Version de GLPI

La page « À propos » confirme l'utilisation de **GLPI 12.0.3**.

![Version de GLPI](./Captures/03_Version_GLPI_12.0.3.png)

## 4. Réutilisation de l'instance

Aucune réinstallation, recréation de base de données ou réinitialisation de configuration n'a été effectuée. L'instance existante est réutilisée afin de préserver les comptes, le parc et l'historique de tickets déjà créés.

Cette VM servira ultérieurement de base au serveur NovaDesk ND-SRV07 lors du raccordement de l'infrastructure au réseau.

## 5. Compétences mobilisées

- Vérification d'un service web sous Debian.
- Contrôle de l'état des services Apache et MariaDB.
- Accès à une console de machine virtuelle.
- Vérification de la version d'une application métier.
- Réutilisation sécurisée d'une instance ITSM existante.
- Documentation d'une validation d'infrastructure.

## 6. Preuves techniques complémentaires

<details>
<summary>Éléments volontairement exclus du dépôt</summary>

- Mots de passe et commandes contenant des secrets.
- Exports ou sauvegardes brutes de la base MariaDB.
- Fichiers de configuration contenant des identifiants.
- Captures de connexion non nécessaires à la preuve.

</details>

## Résultat

L'instance GLPI 12.0.3 existante est opérationnelle. Le tableau de bord est accessible et les services Apache, MariaDB et cron sont actifs sur la VM Debian 13.

## Prochaine mission

L005 — Mission suivante du parcours NovaDesk, après renumérotation des missions déjà couvertes.

