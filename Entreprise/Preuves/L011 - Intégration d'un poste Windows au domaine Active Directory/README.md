# L011 — Intégration d’un poste Windows au domaine Active Directory

`Hyper-V` `Windows 11` `Active Directory` `DNS` `PowerShell` `Troubleshooting` `GLPI`

## Contexte

Le 15 décembre 2026, Yann Robert poursuit le ticket GLPI n°5 de centralisation des identités et des accès Windows du siège `PAR-01`. Après le déploiement du contrôleur de domaine en L009 et le provisionnement des quinze identités en L010, il prépare le poste pilote de Bilal Benali et valide son authentification au domaine.

## 1. Déploiement du poste pilote

La VM `ND-CL02` est créée dans Hyper-V en génération 2, avec 2 vCPU, 6 Gio de mémoire (6144 Mio), un disque VHDX dynamique, le démarrage sécurisé et le TPM virtuel. Windows 11 Entreprise x64 est installé et mis à jour avant le raccordement au réseau interne. Le compte local de maintenance est conservé.

![Création de la VM ND-CL02](./Captures/01_Creation_VM_ND-CL02.png)

![Configuration des deux processeurs virtuels](./Captures/02_Processeurs_virtuels.png)

![Démarrage sécurisé et TPM virtuel](./Captures/03_Secure_Boot_TPM.png)

## 2. Configuration réseau et résolution d’un incident

Le poste reçoit l’adresse statique `10.77.0.102/24`, cohérente avec la maquette réseau du siège, et utilise `10.77.0.10` comme DNS. Le réseau Hyper-V du laboratoire est isolé, sans passerelle par défaut sur la VM.

![Configuration IPv4 et DNS de ND-CL02](./Captures/04_Configuration_IP_DNS.png)

**Incident :** le ping vers le contrôleur de domaine échoue et la requête DNS expire. La configuration IPv4 du serveur est correcte : `10.77.0.10/24`. Le serveur utilise ses propres adresses de bouclage (`127.0.0.1`, `::1`) pour le DNS ; cette différence avec le poste client n’est pas la cause de l’incident.

![Échec de la communication et de la résolution DNS](./Captures/05_Echec_connectivite_DNS.png)

![Contrôle de l’adressage du serveur et ping inverse](./Captures/06_Diagnostic_IP_serveur.png)

Sur l’hôte Hyper-V, le contrôle suivant révèle l’origine de la panne :

```powershell
Get-VMNetworkAdapter -VMName ND-SRV01,ND-CL02 |
    Format-Table VMName,SwitchName,Status
```

Le serveur est raccordé à `NovaDesk-Bureau`, mais le client à `LAB-ADDS`. Malgré un adressage cohérent, les VM ne partagent pas le même réseau virtuel.

![Identification du mauvais commutateur virtuel](./Captures/07_Diagnostic_commutateurs_Hyper-V.png)

Le raccordement de ND-CL02 est corrigé vers `NovaDesk-Bureau`, sans changement du DNS ni désactivation du pare-feu. Le ping obtient quatre réponses (0 % de perte) et la résolution du domaine retourne `10.77.0.10`.

![Connectivité et résolution DNS rétablies](./Captures/08_Connectivite_DNS_retablies.png)

## 3. Jonction au domaine et organisation du poste

Après avoir renommé Windows en `ND-CL02`, le technicien contrôle le nom et la découverte DNS du contrôleur de domaine.

```powershell
hostname
Resolve-DnsName _ldap._tcp.dc._msdcs.ad.novadesk.test -Type SRV
```

L’enregistrement SRV désigne `nd-srv01.ad.novadesk.test` sur le port LDAP 389 et l’adresse IPv4 associée est `10.77.0.10`.

![Nom du poste et découverte du contrôleur de domaine](./Captures/09_Hostname_et_DNS_SRV.png)

La jonction au domaine est effectuée depuis les propriétés système avec le compte administratif distinct `AD\yannrobert.admin`. Le poste est ensuite déplacé dans l’OU `Postes/Paris` depuis la console Utilisateurs et ordinateurs Active Directory, afin de préparer une administration centralisée par GPO.

![Poste membre du domaine ad.novadesk.test](./Captures/10_Integration_domaine.png)

![Objet ordinateur dans l’OU Postes/Paris](./Captures/11_Ordinateur_OU_Paris.png)

## 4. Recette utilisateur

Bilal ouvre une session avec son identité Active Directory. Les contrôles sont réalisés depuis sa session :

```powershell
whoami
hostname
$env:LOGONSERVER
whoami /groups
```

- Identité : `ad\bilal.benali`.
- Poste : `ND-CL02`.
- Serveur d’authentification : `\\ND-SRV01`.
- Groupe local Utilisateurs présent, groupe Administrateurs absent du jeton affiché, niveau d’intégrité moyen.

Ces résultats valident l’authentification centralisée du collaborateur et sa session standard, conformément au principe du moindre privilège.

![Connexion au domaine de Bilal Benali](./Captures/12_Authentification_Bilal.png)

![Contrôle du jeton utilisateur et des groupes](./Captures/13_Controle_privileges_Bilal.png)

## 5. Actualisation du parc et résolution de la demande GLPI

La fiche ordinateur existante `ND-CL02` (ID 2) est actualisée sans créer de doublon : site PAR-01, utilisateur Bilal Benali, état En service, système Windows 11 Entreprise x64, et commentaire documentant les caractéristiques virtuelles, l’IP et le domaine. L’inventaire matériel détaillé est reporté à un futur lab GLPI Agent.

![Fiche du poste pilote dans GLPI](./Captures/14_Fiche_ordinateur_GLPI.png)

![Système d’exploitation renseigné dans GLPI](./Captures/15_OS_GLPI.png)

Yann Robert renseigne la solution du ticket GLPI n°5. Léa Martin l’approuve le 15 décembre 2026 à 19:26, validant le déploiement du poste pilote et la résolution de l’incident réseau.

![Solution approuvée par Léa Martin](./Captures/16_Solution_GLPI_approuvee.png)

## Résultat

Le poste pilote Windows est membre du domaine, organisé dans l’OU du siège et utilisable par Bilal avec son compte métier standard. La demande initiale des L009 à L011 est validée. Les quinze comptes AD ont été provisionnés lors de la L010 ; seule la connexion du poste pilote est testée ici. L’intégration de GLPI à l’annuaire via LDAPS et le déploiement de stratégies GPO restent à réaliser.
