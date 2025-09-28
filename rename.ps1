param(
    [Parameter(Mandatory=$false)]
    [string]$Path = (Get-Location).Path
)

# Fixe l'encodage de sortie (important pour les accents dans la console)
$OutputEncoding = [System.Text.Encoding]::UTF8

# Expression régulière pour trouver le premier titre Markdown
$TitlePattern = '^#\s*[^#\s]'

# Parcourir tous les fichiers .md qui commencent par R
Get-ChildItem -Path $Path -Filter "R*.md" | ForEach-Object {
    $file = $_
    
    Write-Host "Traitement du fichier: $($file.Name)" -ForegroundColor Cyan

    # 1. Extraction de l'indice RXX
    if ($file.Name -match '^(R\d+)') {
        $recommendationIndex = $matches[1] # Ex: 'R01', 'R02', etc.
    } else {
        Write-Host " -> Fichier ignoré: nom ne commence pas par RXX." -ForegroundColor Yellow
        return # Passer au fichier suivant
    }
    
    # 2. Lecture et recherche manuelle du premier titre
    $titleLine = $null
    
    try {
        # Lire les 10 premières lignes du fichier
        $content = Get-Content -Path $file.FullName -Encoding UTF8 -TotalCount 10
    } catch {
        Write-Host " -> Erreur lors de la lecture du contenu: $($_.Exception.Message)" -ForegroundColor Red
        return
    }

    # Chercher manuellement la première ligne qui correspond au titre
    foreach ($line in $content) {
        if ($line.Trim() -match $TitlePattern) {
            $titleLine = $line
            break # Sortir de la boucle une fois le titre trouvé
        }
    }

    if ($null -eq $titleLine) {
        Write-Host " -> Avertissement: Aucun titre Markdown (#) trouvé. Fichier non renommé." -ForegroundColor Yellow
        return
    }
    
    # 3. Nettoyage et préparation du titre pour le nom de fichier
    $rawTitle = ($titleLine -replace '^#+', '').Trim()
    
    # Retirer l'ancien préfixe RXX (ex: 'R01 - Choisir...' -> 'Choisir...')
    # Utilisation de la regex pour gérer divers séparateurs et tirets spéciaux (comme le tiret cadratin)
    $oldPrefixPattern = "^$recommendationIndex\s*[-\u2010\u2011\u2012\u2013\u2014\u2015\uFE63\uFE58\s]*"
    $cleanedTitle = $rawTitle -replace $oldPrefixPattern, ''
    $cleanedTitle = $cleanedTitle.Trim()
    
    # Correction pour R06 qui peut avoir des sauts de ligne dans son titre
    $cleanedTitle = $cleanedTitle.Replace("`n", ' ').Replace("`r", ' ').Trim()

    # Nettoyage final pour créer un nom de fichier sûr
    $safeTitle = $cleanedTitle.Replace(':', '-')
    $safeTitle = $safeTitle -replace '[^\p{L}0-9\s-]', '' # Conserve les lettres, chiffres, espaces et tirets
    $safeTitle = $safeTitle -replace '\s+', '-' # Remplace les espaces multiples par un seul tiret
    $safeTitle = $safeTitle -replace '-+', '-' # Remplace les tirets multiples par un seul
    $safeTitle = $safeTitle.Trim('-') # Supprime les tirets de début/fin
    $safeTitle = $safeTitle.ToLower() # Mettre en minuscules pour la cohérence

    # Remplacement des accents par leurs équivalents sans accent pour un nom de fichier plus sûr
    # Utilisation d'un dictionnaire simple (il n'y a pas d'outil de normalisation Unicode simple en ancien PS)
    $map = @{
        'á'='a'; 'à'='a'; 'â'='a'; 'ä'='a';
        'é'='e'; 'è'='e'; 'ê'='e'; 'ë'='e';
        'í'='i'; 'ì'='i'; 'î'='i'; 'ï'='i';
        'ó'='o'; 'ò'='o'; 'ô'='o'; 'ö'='o';
        'ú'='u'; 'ù'='u'; 'û'='u'; 'ü'='u';
        'ñ'='n'; 'ç'='c';
    }
    
    $map.GetEnumerator() | ForEach-Object {
        $safeTitle = $safeTitle.Replace($_.Name, $_.Value)
    }

    # S'assurer que le titre n'est pas vide après le nettoyage
    if ([string]::IsNullOrWhiteSpace($safeTitle)) {
        $safeTitle = "sans-titre"
    }
    
    # 4. Construction du nouveau nom de fichier complet (RXX---Titre.md)
    $newFileName = "$recommendationIndex---$safeTitle.md"

    # 5. Vérification et Renommage
    if ($file.Name -ne $newFileName) {
        try {
            Rename-Item -Path $file.FullName -NewName $newFileName -Force
            Write-Host " -> Renommé de $($file.Name) à $($newFileName)" -ForegroundColor Green
        } catch {
            Write-Host " -> ÉCHEC du renommage de $($file.Name) : $($_.Exception.Message)" -ForegroundColor Red
        }
    } else {
        Write-Host " -> Nom de fichier déjà conforme : $($file.Name)" -ForegroundColor Yellow
    }
}

Write-Host "`nOpération de renommage de fichier terminée. ✅" -ForegroundColor White