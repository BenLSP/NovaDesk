\# L005 — Recette du dossier DEV-001 depuis CMD



\## Contexte

Recette du devis DEV-001 après le traitement du ticket TKT-003.

Le ticket est déjà clôturé : aucune réouverture n’est nécessaire.



\## Fichiers contrôlés

\- Source : `Données-tests\\Sales\\L003\\DEV-001.pdf`

\- Copie : `Preuves\\L005\\DEV-001.pdf`



\## Tests réalisés



| Test | Commande | Résultat observé |

|---|---|---|

| Inventaire | `dir /b "Données-tests\\Sales\\L003"` | DEV-001.pdf et DEV-001.txt trouvés |

| Référence | `findstr /i /c:"DEV-001" "Données-tests\\Sales\\L003\\DEV-001.txt"` | DEV-001 trouvé |

| Comparaison binaire | `fc /b` entre les deux PDF | Aucune différence ; code 0 |

| Fichier manquant | `fc /b` avec `DEV-001-inexistant.pdf` | Fichier introuvable ; code 2 |

| Empreinte SHA-256 | `certutil -hashfile` sur les deux PDF | Empreintes identiques |



Empreinte SHA-256 :

`221a02c27471ea007f4bb085068d9dbfc2fa71292ee0329ea19ee518305b8de1`



\## Conclusion

La copie du devis DEV-001 est identique au fichier source. Le dossier de preuves contient le PDF copié, l’inventaire et le résultat de comparaison.

