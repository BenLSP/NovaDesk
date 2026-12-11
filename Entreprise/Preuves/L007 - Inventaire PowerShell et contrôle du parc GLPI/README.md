# L007 — Inventaire PowerShell et contrôle du parc GLPI

`Windows 11 Pro` `PowerShell` `CIM` `Get-Volume` `GLPI` `Gestion de parc`

## Contexte

Après le déménagement du siège `PAR-01`, Yann demande un contrôle sur un poste
pilote. Le relevé PowerShell identifie le poste Windows et mesure ses ressources.
Le contrôle dans GLPI vérifie son affectation et l’unicité de sa fiche dans le parc.

> La fiche pédagogique d’origine porte la référence **L009**. La mission est
> classée **L007** dans le dépôt NovaDesk.

## 1. Relevé du poste Windows

| Caractéristique | Valeur observée |
|---|---|
| Nom Windows | `BEN` |
| Système d’exploitation | Microsoft Windows 11 Professionnel |
| Mémoire détectée | 31,7 Gio |

| Volume | Capacité totale | Espace libre au moment du relevé |
|---|---:|---:|
| `C:` | 930,3 Gio | 287,7 Gio |
| `D:` | 1 863 Gio | 1 844,3 Gio |
| `E:` | 931,5 Gio | 925,6 Gio |

Les commandes suivantes reproduisent le relevé. Les valeurs en octets sont
converties en Gio et arrondies à une décimale.

```powershell
$env:COMPUTERNAME

Get-CimInstance -ClassName Win32_OperatingSystem |
    Select-Object Caption

Get-CimInstance -ClassName Win32_ComputerSystem |
    Select-Object @{Name='RAM_Gio'; Expression={
        [math]::Round($_.TotalPhysicalMemory / 1GB, 1)
    }}

Get-Volume -DriveLetter C,D,E |
    Select-Object DriveLetter,
        @{Name='Total_Gio'; Expression={[math]::Round($_.Size / 1GB, 1)}},
        @{Name='Libre_Gio'; Expression={[math]::Round($_.SizeRemaining / 1GB, 1)}}
```

![Relevé PowerShell du poste pilote et des trois volumes](./Captures/01_Releve_PowerShell.png)

## 2. Contrôle de la fiche GLPI

Dans **Parc → Ordinateurs**, une recherche par nom à partir de `BEN` retrouve
la fiche pilote. Le nom affiché dans GLPI est `Ben - Poste Pilote`.

| Champ GLPI | Valeur contrôlée |
|---|---|
| ID de l’actif | `16` |
| Nom de la fiche | `Ben - Poste Pilote` |
| Lieu | `PAR-01` |
| Utilisateur | `BenjiAdmin` |
| Groupe | `Support Paris` |

![Fiche GLPI du poste pilote, actif 16](./Captures/02_Fiche_GLPI_ID16.png)

## 3. Recette

- La seconde recherche par nom a confirmé qu’une seule fiche correspond au poste pilote, l’actif `16`.
- Le second relevé a confirmé l’identité du poste et ses caractéristiques. L’espace libre est une mesure ponctuelle.
- L’ID `16` permet de rattacher le relevé et le contrôle à la même fiche GLPI.

![Résultat de recherche GLPI pour la fiche pilote](./Captures/03_Recherche_GLPI_ID16.png)

## Résultat

Le poste `BEN` est identifié par un relevé PowerShell reproductible et rattaché
à une fiche unique dans le parc GLPI du siège `PAR-01`.
