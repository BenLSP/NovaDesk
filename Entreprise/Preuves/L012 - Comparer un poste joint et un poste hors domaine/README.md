# L012 — Comparer un poste joint et un poste hors domaine

`Windows 11` `Active Directory` `DNS` `PowerShell` `Hyper-V` `UAC`

## Contexte

Le 17 décembre 2026, la recette du site `PAR-01` compare le poste pilote `ND-CL02`, joint à `ad.novadesk.test` en L011, avec le poste hôte `BEN`, en groupe de travail. Elle vérifie aussi le comportement de l’UAC avec un compte standard local. Le ticket GLPI n°5, clôturé en L011, sert de référence pour la mise en service du poste pilote.

## 1. Connexion et contrôles sur le poste joint

L’ouverture de session de Bilal en mode étendu Hyper-V affiche un refus de connexion Bureau à distance. Le passage en session de base permet de poursuivre à la console avec son compte de domaine.

![Refus de connexion à distance en mode étendu Hyper-V](./Captures/01_Refus_connexion_distante.png)

À **16 h 23**, `Get-CimInstance Win32_ComputerSystem` confirme `PartOfDomain = True` et le domaine `ad.novadesk.test` sur `ND-CL02`. La commande `whoami` indique `ad\bilal.benali`. La première requête DNS échoue à cause d’une faute de frappe dans le nom `_msdcs`.

![Appartenance au domaine et identité de Bilal sur ND-CL02](./Captures/02_Appartenance_domaine_ND-CL02.png)

**Bilal utilise un compte standard du domaine.** La L011 a vérifié ses droits sur ND-CL02 avec `whoami /groups`. Le groupe local `Utilisateurs` figurait dans son jeton de session, sans le groupe `Administrateurs`.

[Preuve L011 : contrôle des droits de Bilal](../L011%20-%20Int%C3%A9gration%20d%27un%20poste%20Windows%20au%20domaine%20Active%20Directory/Captures/13_Controle_privileges_Bilal.png)

Après correction, la requête SRV désigne le contrôleur `nd-srv01.ad.novadesk.test`. La réponse contient son adresse `10.77.0.10`.

```powershell
Resolve-DnsName _ldap._tcp.dc._msdcs.ad.novadesk.test -Type SRV
```

![Résolution de l’enregistrement SRV du contrôleur de domaine](./Captures/03_DNS_SRV_ND-CL02.png)

## 2. Contrôles sur le poste hors domaine

À **16 h 29**, `BEN` indique `PartOfDomain = False` et `Domain = WORKGROUP`. La session utilise un compte local. La requête SRV adressée explicitement au serveur `10.77.0.10` expire depuis cet hôte. Ce résultat mesure l’accès au DNS du lab depuis `BEN`. L’appartenance au domaine est établie séparément par `PartOfDomain`.

![Poste BEN en groupe de travail et délai d’attente DNS](./Captures/04_Poste_hors_domaine_BEN.png)

## 3. Élévation UAC avec un compte standard local

Sur `ND-CL02`, une session est ouverte avec le compte standard local `nd-cl02\l012.test`. Lorsque l’utilisateur lance PowerShell en tant qu’administrateur, Windows demande des identifiants administrateur. Les champs sont laissés vides pendant la capture.

![Identification du compte local standard](./Captures/05_Compte_local_standard.png)

![Demande d’identifiants administrateur à l’élévation](./Captures/06_Controle_UAC.png)

## 4. Plan de retour arrière

1. Vérifier depuis la console Hyper-V qu’une session peut s’ouvrir avec un compte administrateur local. Relever les paramètres réseau actuels et ceux à rétablir.
2. Si un retour hors domaine est nécessaire, utiliser le compte autorisé pour remettre `ND-CL02` en groupe de travail `WORKGROUP`, puis redémarrer.
3. Vérifier l’ouverture de session locale et rétablir les paramètres réseau de départ si nécessaire.

Ce plan reste prévisionnel. L’accès administrateur local est un prérequis à valider avant toute sortie du domaine.

## Résultat

La comparaison Windows valide la session de domaine de Bilal avec son compte standard. Le test UAC valide séparément la demande d’identifiants administrateur pour le compte standard local. Les captures documentent l’identité de session, l’appartenance au domaine, les réponses DNS observées et la demande d’élévation. La recette est consignée dans ce dossier avec le ticket GLPI n°5 comme référence de la L011.

