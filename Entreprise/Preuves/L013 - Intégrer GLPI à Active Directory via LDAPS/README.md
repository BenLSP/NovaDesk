# L013 — Intégration de GLPI à Active Directory via LDAPS

`GLPI` `Active Directory` `LDAPS` `TLS` `PKI` `Debian` `Hyper‑V`

## Objectif

Le 1er janvier 2027, NovaDesk raccorde le GLPI du site `PAR-01` à l’annuaire `ad.novadesk.test`. La recette porte sur un utilisateur pilote, Bilal Benali. Elle vérifie la connexion sécurisée, la réutilisation de sa fiche GLPI et l’accès à son historique.

## 1. Raccordement réseau

Sur `srv-glpi-01`, Debian envoyait initialement le trafic vers `10.77.0.10` par la passerelle du `Default Switch` sur `eth0`. Le contrôleur ne répondait pas au ping depuis ce chemin.

![Route initiale de Debian vers le contrôleur de domaine](./Captures/01_Route_initiale.png)

Une seconde carte Hyper‑V est raccordée à `NovaDesk-Bureau`. Debian la détecte sous le nom `eth1`. L’adresse `10.77.0.20/24` est d’abord testée sur cette interface. La route vers `ND-SRV01` passe alors directement par `eth1` et les trois requêtes ICMP reçoivent une réponse.

![Cartes réseau de la VM GLPI dans Hyper‑V](./Captures/02_Cartes_reseau_HyperV.png)

![Route directe et ping réussi vers ND-SRV01](./Captures/03_Route_et_ping_eth1.png)

La configuration est ensuite enregistrée dans `/etc/network/interfaces` après sauvegarde. `eth0` conserve le chemin d’accès existant à GLPI et `eth1` dessert le réseau AD.

```text
auto eth1
iface eth1 inet static
    address 10.77.0.20/24
```

![Configuration statique lue par ifquery](./Captures/04_Configuration_eth1.png)

## 2. Certificat LDAPS du contrôleur

Le port TCP 636 écoute sur `ND-SRV01`, mais la première négociation TLS échoue. Le magasin personnel de l’ordinateur et celui du service `NTDS` sont vides.

![Magasin personnel du service NTDS vide](./Captures/05_Magasin_NTDS_initial.png)

Une demande PKCS#10 est générée sur `ND-SRV01` avec `certreq -new`. Elle contient le nom `nd-srv01.ad.novadesk.test` dans le sujet et le SAN, ainsi que l’usage **Authentification du serveur**. La clé privée du serveur est créée dans le contexte machine et reste sur le contrôleur.

![Création de la demande de certificat sur ND-SRV01](./Captures/06_Demande_certificat.png)

L’autorité privée **NovaDesk Lab Root CA** est créée sur le poste hôte et signe la demande. Windows reçoit le certificat public de l’autorité dans les racines de confiance et le certificat serveur est accepté avec `certreq -accept -machine`. L’association à la clé privée est vérifiée avec `HasPrivateKey : True`.

![Installation de la chaîne de confiance et du certificat serveur](./Captures/07_Certificat_installe.png)

Après redémarrage de `ND-SRV01`, `ldp.exe` établit une connexion SSL sur le **port 636** et affiche `RootDSE`.

![Test LDAPS local réussi avec LDP](./Captures/08_Test_LDAPS_Windows.png)

## 3. Confiance et résolution du nom sur Debian

Seul le **certificat public** de l’autorité est transféré à Debian par DVD virtuel. Il est ajouté à `/usr/local/share/ca-certificates/`, puis `update-ca-certificates` confirme son ajout. OpenSSL établit ensuite une session **TLS 1.3** avec le contrôleur. La réponse `Verification: OK` confirme la confiance dans la chaîne et la correspondance du nom attendu.

![Ajout du certificat public à la confiance Debian](./Captures/09_Confiance_Debian.png)

![Vérification stricte de LDAPS depuis Debian](./Captures/10_Verification_TLS_Debian.png)

Pour ce lab à contrôleur fixe, une entrée dans `/etc/hosts` permet à Debian de résoudre `nd-srv01.ad.novadesk.test` en `10.77.0.10`. GLPI peut ainsi utiliser le même nom que celui du certificat. L’extension PHP LDAP est également vérifiée.

![Résolution locale du nom du contrôleur](./Captures/11_Resolution_nom.png)

![Extension LDAP présente dans PHP 8.4](./Captures/12_Extension_PHP_LDAP.png)

## 4. Configuration et test dans GLPI

Un compte de service standard, `svc-glpi-ldap`, est placé dans l’OU `Compte de Service`. GLPI utilise ce compte pour s’authentifier et lire l’annuaire.

![Compte de service AD actif](./Captures/13_Compte_service_GLPI.png)

Dans **Configuration → Authentification → Annuaires LDAP**, l’annuaire **NovaDesk AD - LDAPS** est créé et activé. La recette conserve une recherche limitée au compte pilote.

- **Serveur** — `ldaps://nd-srv01.ad.novadesk.test` sur le port `636`.
- **Base de recherche** — `OU=Paris,OU=Utilisateurs,DC=ad,DC=novadesk,DC=test`.
- **DN du compte de service** — `CN=svc-glpi-ldap,OU=Compte de Service,DC=ad,DC=novadesk,DC=test`.
- **Identifiant** — `samaccountname`. **Synchronisation** — `objectguid`.
- **Filtre pilote** — `(&(objectClass=user)(objectCategory=person)(sAMAccountName=bilal.benali))`.

![Paramètres de l’annuaire LDAPS dans GLPI](./Captures/14_Annuaire_LDAPS_GLPI.png)

Le test GLPI valide le flux TCP, la base DN, l’URI LDAP, l’authentification du compte de service et la recherche, qui retourne **une entrée**.

![Les cinq contrôles de connexion GLPI sont réussis](./Captures/15_Test_LDAP_GLPI.png)

## 5. Recette du compte pilote

La fiche GLPI existante de `bilal.benali` porte l’**ID 8** et utilise initialement la base interne. Dans l’onglet **Synchronisation**, sa méthode d’authentification est basculée vers **NovaDesk AD - LDAPS**.

![Fiche GLPI ID 8 avant la bascule LDAP](./Captures/16_Bilal_avant_bascule.png)

Bilal ouvre une session avec son compte AD. Son profil **Self‑Service** est conservé et son ticket n°2, **[TKT-003] Export du devis DEV-001**, reste visible dans son historique.

![Ancien ticket visible dans la session Self‑Service de Bilal](./Captures/17_Bilal_ticket_conserve.png)

Côté administration, la fiche porte toujours l’**ID 8**. Elle affiche la source LDAPS, le DN de l’utilisateur, l’identifiant de synchronisation et une dernière connexion et synchronisation au **1er janvier 2027 à 17 h 02**.

![Même fiche et nouvelle connexion synchronisée via LDAP](./Captures/18_Bilal_apres_bascule.png)

## Résultat

La L013 valide le parcours complet pour **Bilal** : du réseau GLPI → AD jusqu’à l’ouverture de session via LDAPS, avec conservation du profil, de l’ID et de l’historique. Le filtre LDAP reste limité à ce compte pilote.

