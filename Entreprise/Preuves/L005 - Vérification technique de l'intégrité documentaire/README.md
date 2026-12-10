# L005 — Recetter le dossier du premier contrat depuis CMD

`Windows CMD` `copy` `dir` `findstr` `fc /b` `certutil` `SHA-256` `GLPI`

## Contexte

Après le traitement du ticket `TKT-003`, Alice doit remettre à Chloé un
lot de preuves reproductible concernant le devis fictif `DEV-001` d'Atelier
Mosaïque. La recette est réalisée depuis l'invite de commandes Windows et
confirme l'intégrité de la copie conservée dans le dossier de preuves.

> La fiche pédagogique porte le numéro L007. Dans le parcours NovaDesk de
> ce dépôt, elle est conservée comme **L005**, les missions précédentes ayant
> été renumérotées ou déjà couvertes.

## Environnement technique

| Technologie | Utilisation |
|---|---|
| Windows 10 | Poste de travail avec compte standard |
| Invite de commandes (`cmd.exe`) | Exécution des contrôles de recette |
| `copy` | Création de la copie du devis |
| `dir /b` et `findstr` | Inventaire et recherche de la référence |
| `fc /b` | Comparaison binaire et lecture du code de sortie |
| `certutil` | Calcul de l'empreinte SHA-256 |
| GLPI | Référence historique du ticket clôturé `TKT-003` |

## 1. Fichiers contrôlés

| Rôle | Chemin dans l'environnement NovaDesk |
|---|---|
| PDF source | `Données-tests\Sales\L003\DEV-001.pdf` |
| Fichier texte de référence | `Données-tests\Sales\L003\DEV-001.txt` |
| PDF copié | `Preuves\L005\DEV-001.pdf` |

Le fichier [DEV-001.pdf](./DEV-001.pdf) est la copie contrôlée et conservée
dans ce dossier.

## 2. Inventaire et recherche de la référence

L'inventaire du dossier de travail a été écrit dans
[Inventaire.txt](./Inventaire.txt). Il contient notamment `DEV-001.pdf` et
`DEV-001.txt`. La référence a ensuite été vérifiée avec :

```cmd
findstr /i /c:"DEV-001" "Données-tests\Sales\L003\DEV-001.txt"
```

Le résultat affiche bien `DEV-001`.

L'inventaire est conservé comme trace de l'exécution initiale : il mentionne
encore le nom historique `test-restauration-L003.txt.txt`, avant la
normalisation des fichiers de contrôle correspondants.

## 3. Comparaison binaire de la copie

La comparaison a été exécutée avec :

```cmd
fc /b "Données-tests\Sales\L003\DEV-001.pdf" "Preuves\L005\DEV-001.pdf" > "Preuves\L005\Comparaison.txt"
echo %errorlevel%
```

`errorlevel` retourne **0** et le résultat conservé dans
[Comparaison.txt](./Comparaison.txt) indique qu'aucune différence n'a été
trouvée. La copie est donc identique au PDF source, octet par octet.

![Référence et comparaison binaire réussie](./Captures/01_Reference_et_comparaison_OK.png)

## 4. Cas d'erreur : fichier absent

Un second test a volontairement ciblé
`Preuves\L005\DEV-001-inexistant.pdf`. La commande `fc /b` retourne le
code **2** et indique que le fichier ou le dossier n'existe pas.

Ce code ne correspond pas à une différence de contenu : il signale un
problème d'accès au fichier demandé.

![Test avec fichier manquant, code 2](./Captures/02_Fichier_manquant_code_2.png)

## 5. Vérification SHA-256

Les deux fichiers PDF ont été contrôlés avec `certutil -hashfile`.
L'empreinte obtenue est identique dans les deux cas :

```text
221A02C27471EA007F4BB085068D9DDBFC2FA71292EE0329EA19EE518305B8DE1
```

![Empreintes SHA-256 identiques](./Captures/03_Empreintes_SHA256_identiques.png)

## 6. Suivi GLPI

Le ticket `TKT-003` avait déjà été résolu et validé par Bilal lors de L003.
La recette est donc conservée comme preuve technique locale : le ticket
n'est pas rouvert et aucune nouvelle demande n'est créée.

## 7. Livrables

- `DEV-001.pdf` : copie contrôlée du devis ;
- `Inventaire.txt` : contenu du dossier source ;
- `Comparaison.txt` : résultat de la comparaison binaire ;
- `Recette.md` : commandes et résultats observés ;
- `Captures/` : preuves visuelles de l'inventaire, des contrôles et des
  livrables.

![Liste finale des livrables](./Captures/04_Livrables_L005.png)

## Résultat

La copie du devis `DEV-001.pdf` est intègre : `fc /b` retourne `0`, aucune
différence binaire n'est détectée et les deux empreintes SHA-256 sont
identiques. Le test négatif retourne `2` car le fichier ciblé n'existe pas,
ce qui distingue clairement une absence de fichier d'une différence entre
deux fichiers accessibles.

## Prochaine mission

L006 — Mission suivante du parcours NovaDesk.
