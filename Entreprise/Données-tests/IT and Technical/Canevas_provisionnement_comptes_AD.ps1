# Exécuter le fichier entier en une seule fois.
& {
    <#
    NovaDesk | Canevas interne de provisionnement des identités AD DS

    Objet  : créer les comptes collaborateurs approuvés dans GLPI.
    Source : demande d'arrivée ou demande de centralisation des identités.

    Pour chaque demande GLPI, conserver ce canevas vierge et préparer une copie
    de travail. Le technicien renseigne la section 1 à partir de la demande
    approuvée et de sa feuille interne de provisionnement.

    Le mode Creation provisionne tout le lot en une seule exécution.
    Les mots de passe initiaux sont générés automatiquement et enregistrés
    sous forme de fichiers d'identifiants chiffrés dans le profil Windows
    du technicien. Le changement du mot de passe est exigé à la connexion.
    #>

    # ================================================================
    # 1. INFORMATIONS À RENSEIGNER PAR LE TECHNICIEN
    # ================================================================

    $TicketGLPI = ''             # Numéro de la demande validée
    $Mode = 'Creation'           # Creation ou Simulation
    $Bureau = 'PAR-01'           # Site demandé dans GLPI
    $OU = 'OU=Paris,OU=Utilisateurs,DC=ad,DC=novadesk,DC=test'

    # Mode de saisie par colonnes : inscrire les valeurs séparées par des virgules,
    # dans le même ordre pour tous les champs. Le script formera une fiche par
    # collaborateur. La saisie de fiches individuelles reste également possible.

    $Collaborateurs = @(
        [pscustomobject]@{
            Prenom      = @()
            Nom         = @()
            Identifiant = @()
            Matricule   = @()
            Mail        = @()
            Fonction    = @()
            Service     = @()
            Responsable = @()
        }
    )

    # ================================================================
    # 2. PARAMÈTRES DU LABORATOIRE NOVADESK
    # ================================================================

    $ErrorActionPreference = 'Stop'
    $Domaine = 'ad.novadesk.test'
    $Societe = 'NovaDesk'

    # ================================================================
    # 3. CONTRÔLE DES DONNÉES ET DES PRÉREQUIS
    # ================================================================

    if ([string]::IsNullOrWhiteSpace($TicketGLPI)) {
        throw 'Renseigner le numéro de ticket GLPI avant de continuer.'
    }

    if ($TicketGLPI -notmatch '^\d+$') {
        throw 'Le numéro de ticket GLPI doit être numérique.'
    }

    if ($Mode -notin @('Simulation', 'Creation')) {
        throw 'Mode inconnu. Choisir Simulation ou Creation.'
    }

    if ([string]::IsNullOrWhiteSpace($Bureau) -or [string]::IsNullOrWhiteSpace($OU)) {
        throw 'Renseigner le site et la cible OU.'
    }

    if ($Collaborateurs.Count -eq 0) {
        throw 'Le lot de collaborateurs est vide.'
    }

    $ChampsObligatoires = @(
        'Prenom', 'Nom', 'Identifiant', 'Matricule',
        'Mail', 'Fonction', 'Service', 'Responsable'
    )

    # Une fiche contenant une liste par champ est convertie en objets individuels.
    # Le contrôle des longueurs empêche de décaler les données entre deux personnes.
    if ($Collaborateurs.Count -eq 1) {
        $Colonnes = $Collaborateurs[0]
        $ChampsEnListe = @($ChampsObligatoires | Where-Object { $Colonnes.$_ -is [array] })

        if ($ChampsEnListe.Count -gt 0) {
            $Nombre = @($Colonnes.Identifiant).Count
            if ($Nombre -eq 0) {
                throw 'Renseigner au moins un collaborateur dans le lot.'
            }

            foreach ($Champ in $ChampsObligatoires) {
                $NombreValeurs = @($Colonnes.$Champ).Count
                if ($NombreValeurs -ne $Nombre) {
                    throw "Le champ $Champ contient $NombreValeurs valeurs. Le lot en attend $Nombre."
                }
            }

            $Collaborateurs = @(for ($i = 0; $i -lt $Nombre; $i++) {
                $Fiche = [ordered]@{}
                foreach ($Champ in $ChampsObligatoires) {
                    $Valeurs = @($Colonnes.$Champ)
                    $Fiche[$Champ] = $Valeurs[$i]
                }
                [pscustomobject]$Fiche
            })
        }
    }

    foreach ($Collaborateur in $Collaborateurs) {
        foreach ($Champ in $ChampsObligatoires) {
            if ($Collaborateur.$Champ -is [array]) {
                throw "Le champ $Champ d'une fiche individuelle contient plusieurs valeurs."
            }
            $Valeur = ([string]$Collaborateur.$Champ).Trim()
            if ([string]::IsNullOrWhiteSpace($Valeur)) {
                throw "Le champ $Champ est manquant dans une fiche."
            }
            $Collaborateur.$Champ = $Valeur
        }
        if ($Collaborateur.Identifiant -notmatch '^[a-zA-Z0-9][a-zA-Z0-9._-]{0,19}$') {
            throw "Identifiant non conforme à la convention NovaDesk : $($Collaborateur.Identifiant)"
        }
    }

    foreach ($Champ in @('Identifiant', 'Matricule', 'Mail')) {
        $Doublons = $Collaborateurs | Group-Object -Property $Champ |
            Where-Object { $_.Count -gt 1 }
        if ($Doublons) {
            throw "Doublon détecté dans le lot pour le champ $Champ."
        }
    }

    Import-Module ActiveDirectory

    if ((Get-ADDomain).DNSRoot -ne $Domaine) {
        throw 'Le domaine Active Directory ne correspond pas à NovaDesk.'
    }

    Get-ADOrganizationalUnit -Identity $OU | Out-Null

    # ================================================================
    # 4. PRÉPARATION DU LOT
    # ================================================================

    $PlanCreation = foreach ($Collaborateur in $Collaborateurs) {
        $Identifiant = $Collaborateur.Identifiant.Trim()
        $Matricule = $Collaborateur.Matricule.Trim()
        $Mail = $Collaborateur.Mail.Trim()
        $NomComplet = "$($Collaborateur.Prenom) $($Collaborateur.Nom)"

        $ComptesExistants = @(Get-ADUser -Properties EmployeeID,EmailAddress -Filter {
            SamAccountName -eq $Identifiant -or EmployeeID -eq $Matricule -or mail -eq $Mail
        })

        if ($ComptesExistants.Count -gt 0) {
            $Correspondance = $ComptesExistants.Count -eq 1 -and
                $ComptesExistants[0].SamAccountName -eq $Identifiant -and
                $ComptesExistants[0].EmployeeID -eq $Matricule -and
                $ComptesExistants[0].EmailAddress -eq $Mail -and
                $ComptesExistants[0].Enabled

            if (-not $Correspondance) {
                throw "Compte ou attribut déjà utilisé pour $Identifiant. Vérification manuelle nécessaire."
            }

            $Action = 'Déjà présent'
        }
        else {
            $NomExistant = Get-ADUser -SearchBase $OU -SearchScope OneLevel -Filter { Name -eq $NomComplet }
            if ($NomExistant) {
                throw "Le nom $NomComplet est déjà utilisé dans l'OU cible. Vérifier l'homonyme."
            }

            # Le compte du responsable doit déjà exister et être actif.
            $Manager = Get-ADUser -Identity $Collaborateur.Responsable
            if (-not $Manager.Enabled) {
                throw "Le responsable $($Collaborateur.Responsable) est désactivé."
            }

            $Action = 'À créer'
        }

        [pscustomobject]@{
            Identifiant = $Identifiant
            Matricule   = $Matricule
            Service     = $Collaborateur.Service
            Responsable = $Collaborateur.Responsable
            Mail        = $Mail
            Action      = $Action
            NomComplet  = $NomComplet
            Donnees     = $Collaborateur
        }
    }

    $NomsEnDouble = $PlanCreation | Where-Object Action -eq 'À créer' |
        Group-Object NomComplet | Where-Object Count -gt 1
    if ($NomsEnDouble) {
        throw 'Le lot contient des homonymes. Choisir des noms AD distincts avant la création.'
    }

    if (@($PlanCreation).Count -ne $Collaborateurs.Count) {
        throw 'Le plan de création ne couvre pas tous les collaborateurs du lot.'
    }

    Write-Host "Ticket GLPI $TicketGLPI - mode $Mode"
    $PlanCreation | Format-Table Identifiant,Matricule,Service,Responsable,Mail,Action -AutoSize

    # ================================================================
    # 5. CRÉATION DES COMPTES
    # ================================================================

    if ($Mode -eq 'Creation') {
        $ACreer = @($PlanCreation | Where-Object Action -eq 'À créer')
        if ($ACreer.Count -gt 0) {
            if ([Environment]::OSVersion.Platform -ne [PlatformID]::Win32NT) {
                throw 'Le stockage chiffré des identifiants nécessite Windows.'
            }

            $ProfilLocal = [Environment]::GetFolderPath('LocalApplicationData')
            $DossierSecrets = Join-Path $ProfilLocal "NovaDesk\Provisionnement\GLPI-$TicketGLPI"
            New-Item -ItemType Directory -Path $DossierSecrets -Force | Out-Null
            $Strategie = Get-ADDefaultDomainPasswordPolicy
            $LongueurAleatoire = [Math]::Max(24, [int]$Strategie.MinPasswordLength)
        }

        foreach ($Entree in $ACreer) {

            $Collaborateur = $Entree.Donnees
            $NomComplet = "$($Collaborateur.Prenom) $($Collaborateur.Nom)"
            $Manager = Get-ADUser -Identity $Collaborateur.Responsable
            $FichierIdentifiant = Join-Path $DossierSecrets "$($Entree.Identifiant).clixml"

            if (Test-Path -LiteralPath $FichierIdentifiant -PathType Leaf) {
                # Réutilisation du secret existant si une tentative précédente a échoué.
                $IdentifiantProtege = Import-Clixml -LiteralPath $FichierIdentifiant
                if ($IdentifiantProtege -isnot [pscredential] -or $IdentifiantProtege.UserName -ne $Entree.Identifiant) {
                    throw "Fichier d'identifiants incompatible pour $($Entree.Identifiant)."
                }
            }
            else {
                $Octets = New-Object byte[] $LongueurAleatoire
                $Generateur = [System.Security.Cryptography.RandomNumberGenerator]::Create()
                try {
                    $Generateur.GetBytes($Octets)
                    $MotDePasse = ConvertTo-SecureString ([Convert]::ToBase64String($Octets) + 'aA1!') -AsPlainText -Force
                }
                finally {
                    $Generateur.Dispose()
                    [Array]::Clear($Octets, 0, $Octets.Length)
                }

                $IdentifiantProtege = [pscredential]::new($Entree.Identifiant, $MotDePasse)
                # Export-Clixml chiffre les identifiants sur Windows avec DPAPI.
                # Le fichier doit être créé avant l'objet AD pour pouvoir récupérer
                # le mot de passe après une interruption.
                $IdentifiantProtege | Export-Clixml -LiteralPath $FichierIdentifiant -NoClobber
            }

            $Parametres = @{
                Name                  = $NomComplet
                DisplayName           = $NomComplet
                GivenName             = $Collaborateur.Prenom
                Surname               = $Collaborateur.Nom
                SamAccountName        = $Entree.Identifiant
                UserPrincipalName     = "$($Entree.Identifiant)@$Domaine"
                EmailAddress          = $Entree.Mail
                EmployeeID            = $Entree.Matricule
                Title                 = $Collaborateur.Fonction
                Department            = $Collaborateur.Service
                Company               = $Societe
                Office                = $Bureau
                Manager               = $Manager.DistinguishedName
                Path                  = $OU
                Description           = "Provisionnement - ticket GLPI $TicketGLPI"
                AccountPassword       = $IdentifiantProtege.Password
                Enabled               = $true
                ChangePasswordAtLogon = $true
            }

            New-ADUser @Parametres
            Write-Host "Compte créé : $($Entree.Identifiant)"
        }

        if ($ACreer.Count -gt 0) {
            Write-Host "Identifiants initiaux chiffrés : $DossierSecrets"
        }

        # Contrôle de recette à joindre au suivi du ticket.
        $Resultats = @(
            Get-ADUser -Filter * -SearchBase $OU -Properties EmployeeID,EmailAddress,Department,Office |
                Sort-Object EmployeeID
        )

        $Resultats | Format-Table Name,SamAccountName,EmployeeID,EmailAddress,Department,Office,Enabled -AutoSize
        Write-Host "Nombre de comptes dans le périmètre : $($Resultats.Count)"
    }
    else {
        Write-Host 'Simulation terminée. Vérifier le lot puis sélectionner le mode Creation.'
    }
}
