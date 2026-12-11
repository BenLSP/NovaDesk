# L008 — Diagnostic d’un échec de résolution DNS

`DNS` `TCP` `HTTP` `PowerShell` `curl` `GLPI`

## Contexte

Chloé Bernard demande de diagnostiquer un échec d’accès à un nom de test depuis
le poste pilote `BEN` du siège `PAR-01` (actif GLPI n°16). Le test simule un
échec de résolution et vérifie que le serveur web de GLPI reste joignable.

> La fiche pédagogique d’origine porte la référence **L010**. La mission est
> classée **L008** dans le parcours NovaDesk.

## 1. Contrôles TCP et DNS

```powershell
Test-NetConnection -ComputerName 172.22.65.94 -Port 80 |
    Select-Object RemoteAddress, RemotePort, TcpTestSucceeded

nslookup example.com
nslookup novadesk-inexistant.invalid
```

| Contrôle | Résultat observé |
|---|---|
| Connexion à `172.22.65.94:80` | `TcpTestSucceeded = True` |
| Résolution de `example.com` | Réponses IPv4 et IPv6 |
| Résolution de `novadesk-inexistant.invalid` | `Non-existent domain`, résultat attendu |

## 2. Comparaison HTTP sur le même nom

```powershell
curl.exe -I http://glpi.novadesk.invalid/

curl.exe -I --resolve glpi.novadesk.invalid:80:172.22.65.94 http://glpi.novadesk.invalid/ |
    Select-String '^HTTP/'
```

La première commande retourne `curl: (6) Could not resolve host`. La seconde
utilise la même URL et associe le nom à l’adresse du serveur pour cette seule
invocation. La requête `HEAD` reçoit `HTTP/1.1 200 OK`. La comparaison situe
l’échec simulé au niveau de la résolution du nom et confirme que le serveur web
répond. Le filtre PowerShell conserve la ligne de statut HTTP dans la preuve.

![Échec de résolution puis réponse HTTP 200 pour le même nom](./Captures/01_Diagnostic_DNS_HTTP.png)

## 3. Suivi GLPI

Le diagnostic est consigné dans le ticket **n°4**, intitulé `[L008] Échec simulé
de résolution DNS sur le poste pilote`. La description identifie l’actif n°16.
Alice Dubois a documenté la solution et joint la capture du test. Chloé Bernard a
accepté la solution le **11 décembre 2026 à 18 h 10**, heure locale du lab.

![Ticket GLPI n°4 avec solution acceptée](./Captures/02_Ticket_GLPI_04_solution_acceptee.png)
