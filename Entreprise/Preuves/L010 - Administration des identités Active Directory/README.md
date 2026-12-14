# L010 — Administration des identités Active Directory

`Active Directory` `ADUC` `PowerShell` `Provisionnement` `GLPI` `Cisco Packet Tracer` `VLAN` `ACL`

## Contexte

Le 14 décembre 2026, la mise en service du domaine `ad.novadesk.test` permet de centraliser les identités des quinze collaborateurs du siège `PAR-01`. Léa Martin confie cette opération à Yann Robert dans le ticket GLPI n°5, ouvert lors de la L009. Le travail couvre la maquette réseau, l’organisation de l’annuaire, la préparation des données et la création des comptes.

## 1. Actualisation de la maquette réseau

La [maquette network_v3.pkt](./network_v3.pkt) ajoute le contrôleur de domaine `ND-SRV01` (`10.77.0.10/24`) sur le port `Fa0/10` du switch `SW-PAR-01-B`, dans le VLAN 10 BUREAU. Le serveur de démonstration `SRV-DEMO-01` reste dans le VLAN 30. La maquette représente la connectivité réseau du siège et l’isolation des invités.

![Topologie du siège avec ND-SRV01](./Captures/01_Topologie_ND-SRV01.png)

![Port Fa0/10 associé au VLAN 10](./Captures/02_VLAN10_Fa0-10.png)

| Test dans Packet Tracer | Résultat |
|---|---|
| `ND-CL02` vers `10.77.0.10` | 4 réponses, 0 % de perte |
| `INVITE-01` vers `10.77.0.10` | 0 réponse, 100 % de perte |

![Accès autorisé pour le poste de Bilal](./Captures/03_Ping_bureau_OK.png)

![Accès bloqué depuis le réseau invité](./Captures/04_Ping_invite_bloque.png)

## 2. Structuration de l’annuaire

Depuis la console Utilisateurs et ordinateurs Active Directory, les unités d’organisation `Utilisateurs/Paris`, `Groupes` et `Postes/Paris` sont créées. Les cinq comptes des fondateurs sont créés manuellement et renseignés à partir de leur identité métier, avec le matricule `employeeID`, l’adresse mail, le bureau, le service et le responsable.

![Arborescence initiale des OU](./Captures/05_Unites_organisation.png)

![Exemple de matricule RH renseigné dans les attributs AD](./Captures/06_Attribut_employeeID.png)

![Informations d’organisation de Léa Martin](./Captures/07_Attributs_organisation.png)

![Vérification PowerShell des cinq comptes pilotes](./Captures/08_Cinq_comptes_pilotes.png)

## 3. Séparation des identités privilégiées

Le compte métier `yann.robert` appartient au groupe Utilisateurs du domaine. Le compte distinct `yannrobert.admin`, réservé à l’administration du laboratoire, appartient également au groupe Admins du domaine. Les appartenances ont été contrôlées avec `Get-ADPrincipalGroupMembership`.

![Comparaison des appartenances aux groupes des deux comptes](./Captures/09_Separation_comptes_Yann.png)

## 4. Demande interne et préparation du lot

Léa complète le ticket GLPI n°5 par une demande de provisionnement des dix collaborateurs déjà enregistrés dans le parc. Le technicien renseigne une feuille interne à partir des fiches GLPI, en vérifie les identifiants, le matricule, l’adresse mail, le service et le responsable, puis corrige l’affectation d’Emma Petit lors de la revue de la source.

- [Demande interne de provisionnement, ticket GLPI n°5](../../Donn%C3%A9es-tests/IT%20and%20Technical/L010_Demande_provisionnement_AD_GLPI5.pdf)
- [Canevas PowerShell interne réutilisable](../../Donn%C3%A9es-tests/IT%20and%20Technical/Canevas_provisionnement_comptes_AD.ps1)

![Demande et feuille interne jointe au ticket](./Captures/10_Demande_L010_GLPI.png)

## 5. Provisionnement PowerShell par lot

Le technicien utilise un canevas d’automatisation fourni et renseigne sa section de données, à partir de la feuille interne validée. Le canevas est prévu pour être conservé vierge et réutilisé pour les futures intégrations. La [copie de travail corrigée de la L010](./L010_Provisionnement_AD_GLPI5.ps1) contient le lot de dix collaborateurs.

Une première tentative met en évidence une incompatibilité entre la saisie par colonnes et le format individuel attendu par le script. Le contrôle des données signale l’erreur et le lot reste à créer. Le canevas est ensuite adapté pour convertir les listes en objets individuels, contrôler l’égalité des longueurs et exécuter le traitement dans un seul bloc PowerShell.

![Erreur de format rencontrée et identifiée lors de la préparation](./Captures/11_Controle_format_donnees.png)

La version utilisée pour le provisionnement vérifie les doublons, l’existence des responsables et le domaine cible. Elle crée les comptes avec `New-ADUser`, génère un mot de passe initial distinct et exige son changement à la première connexion. Les identifiants initiaux sont stockés localement sous forme chiffrée via `Export-Clixml` et DPAPI.

L’exécution en mode `Creation` crée les dix comptes. La recette PowerShell affiche quinze collaborateurs actifs dans l’OU Paris.

![Création effective des dix comptes et contrôle des quinze comptes actifs](./Captures/12_Provisionnement_lot_10.png)

## 6. Correction d’une identité et validation

Le contrôle final révèle une inversion de l’identifiant de Louis Michel (`michel.louis`). L’identifiant est corrigé dans les propriétés du compte Active Directory, puis l’UPN, le `SamAccountName`, le matricule `ND-EMP-0015` et l’adresse mail sont vérifiés avec PowerShell.

```powershell
Get-ADUser louis.michel -Properties EmployeeID,EmailAddress |
    Select-Object Name,SamAccountName,UserPrincipalName,EmployeeID,EmailAddress
```

![Identité de Louis Michel corrigée et vérifiée](./Captures/13_Correction_louis_michel.png)

## 7. Suivi de l’intervention dans GLPI

Yann ajoute son compte rendu au ticket n°5, avec les quinze identités, la création du lot de dix comptes, la séparation du compte administratif et la correction de Louis. Le ticket reste en cours pour la validation du poste pilote Windows en L011.

![Compte rendu final de la L010 dans GLPI](./Captures/14_Suivi_GLPI_L010.png)

## Résultat

Les quinze collaborateurs disposent de comptes métier actifs dans Active Directory. Le provisionnement en lot, la vérification des attributs et le contrôle des privilèges ont été réalisés. Les prochaines étapes du projet porteront sur l’intégration du poste de Bilal au domaine et le raccordement de GLPI à l’annuaire par LDAPS.

La console Active Directory confirme les quinze comptes dans l’OU `Utilisateurs/Paris`. Les dix comptes provisionnés portent la description `Provisionnement - ticket GLPI 5`. L’OU `Utilisateurs/Administration` apparaît également dans l’arborescence.

![Vue finale des quinze collaborateurs dans Active Directory](./Captures/15_Annuaire_15_collaborateurs.png)
