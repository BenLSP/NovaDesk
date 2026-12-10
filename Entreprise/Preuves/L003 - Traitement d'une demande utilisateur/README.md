# L003 — Traiter le premier ticket client et prouver une restauration

`GLPI` `ITSM` `Gestion documentaire` `Restauration` `Validation utilisateur`

## Contexte

NovaDesk utilise l'environnement préparé lors de L001 et le réseau documenté lors de L002. Bilal Benali attend le devis `DEV-001` pour Atelier Mosaïque. Alice Dubois traite la demande, vérifie le document et documente une restauration de fichier de contrôle.

## Environnement technique

| Technologie | Utilisation |
|---|---|
| GLPI | Création, traitement, suivi et clôture de la demande |
| Données-tests | Stockage du devis et simulation de mauvais emplacement |
| Texte, Word et PDF | Formats du devis `DEV-001` |
| Fichier texte | Test de sauvegarde et de restauration |
| Poste associé | `ND-CL02`, poste de Bilal |

## 1. Création et attribution du ticket

La demande de Bilal a été enregistrée dans GLPI.

| Élément | Valeur |
|---|---|
| Identifiant GLPI | 2 |
| Titre | `[TKT-003] Export du devis DEV-001` |
| Type | Demande de service |
| Demandeur | Bilal Benali |
| Technicienne attribuée | Alice Dubois |
| Lieu | PAR-00 |
| Catégorie | Interne |
| Priorité | Moyenne |
| Équipement associé | `ND-CL02` |

![Création du ticket](./Captures/01_Creation_ticket.png)

![Attribution à Alice](./Captures/02_Attribution_Alice.png)

## 2. Vérification du devis DEV-001

Les livrables fictifs suivants ont été créés pour la mission :

- [DEV-001.txt](../../Données-tests/Sales/L003/DEV-001.txt)
- [DEV-001.docx](../../Données-tests/Sales/L003/DEV-001.docx)
- [DEV-001.pdf](../../Données-tests/Sales/L003/DEV-001.pdf)

Les chemins de référence sont :

- `Entreprise/Données-tests/Sales/L003/DEV-001.txt`
- `Entreprise/Données-tests/Sales/L003/DEV-001.docx`
- `Entreprise/Données-tests/Sales/L003/DEV-001.pdf`

Une copie du PDF a été volontairement placée dans le mauvais dossier `Technical`. Alice a confirmé que le fichier s'ouvrait correctement, identifié le chemin de référence puis supprimé la copie mal placée. Le devis reste disponible dans `Sales`.

![PDF ouvert depuis le mauvais emplacement](./Captures/03_PDF_mauvais_emplacement.png)

![Diagnostic documenté par Alice](./Captures/04_Diagnostic_Alice.png)

## 3. Test de restauration

Un fichier de contrôle sans donnée métier, `test-restauration-L003.txt`, a été sauvegardé, supprimé uniquement de son emplacement de travail puis restauré. Son contenu a été comparé à la version sauvegardée et déclaré identique.

Ce test valide une restauration locale pédagogique. Il ne constitue pas une stratégie de sauvegarde de production : une sauvegarde robuste doit être stockée sur un support distinct ou dans un service séparé.

## 4. Validation et clôture

Alice a documenté la correction : la copie mal placée a été supprimée, le devis de référence reste accessible dans `Sales` et le test de restauration est validé. Bilal a approuvé la solution.

Le ticket est passé à l'état **Résolu** puis a été approuvé par le demandeur, ce qui clôt l'intervention.

![Ticket résolu](./Captures/05_Ticket_resolu.png)

![Validation de Bilal](./Captures/06_Validation_Bilal.png)

## 5. Compétences mobilisées

- Création et attribution d'une demande de service dans GLPI.
- Qualification et suivi d'une demande utilisateur.
- Association d'un poste à un ticket.
- Gestion de documents Word et PDF.
- Identification d'un mauvais emplacement de fichier.
- Vérification de l'ouverture d'un PDF.
- Sauvegarde et restauration d'un fichier de contrôle.
- Validation d'une solution par le demandeur.
- Documentation et clôture d'une intervention.

## 6. Preuves techniques complémentaires

<details>
<summary>Afficher les éléments conservés</summary>

- Les livrables du devis `DEV-001` sont conservés dans `Entreprise/Données-tests/Sales/L003/` aux formats texte, Word et PDF.
- Les captures GLPI montrent la demande, l'attribution, le diagnostic, le statut résolu et l'approbation finale.
- Le fichier de contrôle de restauration n'est pas conservé ici, car il ne contient aucune donnée métier et n'est utilisé que pour la simulation.

</details>

## Résultat

La demande de Bilal a été traitée et clôturée. Le devis fictif `DEV-001` est disponible à son emplacement de référence, la copie erronée a été supprimée, la restauration du fichier de contrôle a été validée et Bilal a approuvé la solution.

Les fichiers `DEV-001.txt` et `DEV-001.pdf` restent disponibles dans le dossier métier `Sales/L003` pour leur réutilisation lors de [L005](../L005%20-%20Vérification%20technique%20de%20l'intégrité%20documentaire/README.md).

## Prochaine mission

L004 — Préparer et sécuriser l'environnement de travail suivant le parcours NovaDesk.

