param(
    [Parameter(Mandatory=$true)]
    [string]$Path
)

# Définit le modèle de recherche pour l'ID (32 caractères alphanumériques précédés d'un espace) :
$Pattern = ' [a-zA-Z0-9]{32}$' 
# Le '$' à la fin assure que l'ID est la dernière chose dans le nom de base

# Récupère tous les fichiers dans le chemin spécifié
Get-ChildItem -Path $Path -File | ForEach-Object {
    $OriginalName = $_.Name
    $BaseName = $_.BaseName
    $Extension = $_.Extension

    # On teste la correspondance sur le nom complet (BaseName)
    if ($BaseName -match $Pattern) {
        # Remplace la correspondance (l'espace et l'ID) par une chaîne vide
        # Note : On utilise la fonction Split-Path pour obtenir le chemin sans le nom
        $NewBaseName = $BaseName -replace $Pattern, ""
        $NewName = $NewBaseName + $Extension
        $NewPath = Join-Path -Path (Split-Path -Path $_.FullName -Parent) -ChildPath $NewName

        Write-Host "Renommage : '$OriginalName' -> '$NewName'"

        # Exécute le renommage
        Rename-Item -Path $_.FullName -NewName $NewName -Force
    } else {
        # Utiliser l'encodage par défaut de l'hôte pour un meilleur affichage des accents.
        Write-Host "Ignoré : '$OriginalName' (Pas de correspondance d'ID trouvée)" -ForegroundColor Yellow
    }
}