# Définir le chemin d'accès aux fichiers Markdown
$Path = "."
$OutputFile = "README.md" # Renommez ce fichier en 'Home.md' ou 'Index.md' pour le charger sur le wiki

# Initialiser un tableau pour stocker les objets de données
$MarkdownData = @()

# Expressions régulières robustes (tolèrent l'indentation et les valeurs mono-ligne)
$RegexPattern = @{
    Title = '#\s*(?<Title>[^\n]*)' 
    Indice = '^\s*Indice:\s*(?<Indice>[^\n]*)'
    NiveauDurcissement = '^\s*Niveau de durcissement:\s*(?<NiveauDurcissement>[^\n]*)'
    Person = '^\s*Person:\s*(?<Person>[^\n]*)'
    Niveau = '^\s*Niveau\s*:\s*(?<Niveau>[^\n]*)'
}

# Parcourir tous les fichiers .md dans le chemin
Get-ChildItem -Path $Path -Filter "*.md" | ForEach-Object {
    $FileName = $_.Name 
    $Content = Get-Content -Path $_.FullName -Raw -Encoding UTF8
    
    # Créer un objet temporaire avec des valeurs par défaut
    $FileObject = [PSCustomObject]@{
        "Fichier" = $FileName
        "Titre (Lien)" = ""
        "Indice" = "N/A"
        "Niveau de durcissement" = "N/A"
        "Personne" = "N/A"
        "Niveau" = "N/A"
    }
    
    # Extraire les valeurs à l'aide des expressions régulières
    foreach ($Key in $RegexPattern.Keys) {
        $Match = [regex]::Match($Content, $RegexPattern.$Key, [System.Text.RegularExpressions.RegexOptions]::Multiline)
        
        if ($Match.Success -and $Match.Groups[$Key].Success) {
            $PropertyValue = $Match.Groups[$Key].Value.Trim()
            
            switch ($Key) {
                "Title" { 
                    $LinkText = $PropertyValue
                    
                    # CORRECTION DU LIEN WIKI INTERNE : Nom de la page SANS extension
                    $PageName = $FileName.Replace(".md", "")
                    
                    # Format : [Titre de la page](Nom de la page)
                    $FileObject."Titre (Lien)" = "[$LinkText]($PageName)"
                }
                "Indice" { $FileObject."Indice" = $PropertyValue }
                "NiveauDurcissement" { $FileObject."Niveau de durcissement" = $PropertyValue }
                "Person" { $FileObject."Personne" = $PropertyValue }
                "Niveau" { $FileObject."Niveau" = $PropertyValue }
            }
        }
    }
    
    # Si le titre n'a pas été trouvé, utilise le nom du fichier comme texte du lien
    if ([string]::IsNullOrWhiteSpace($FileObject."Titre (Lien)")) {
        $PageName = $FileName.Replace(".md", "")
        $FileObject."Titre (Lien)" = "[$PageName]($PageName)"
    }

    $MarkdownData += $FileObject
}

# --- Fonction ConvertTo-MarkdownTable (Inchangée) ---

function ConvertTo-MarkdownTable {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, ValueFromPipeline)]
        [psobject[]]$InputObject,
        [switch]$Compress,
        [switch]$PadHeader
    )

    begin {
        $objects = @()
    }
    process {
        $objects += $InputObject
    }
    end {
        if ($objects.Count -eq 0) { return }

        $columns = @()
        $columnWidths = @{}
        
        $objects[0].PSObject.Properties | ForEach-Object {
            $columns += $_.Name
            $columnWidths[$_.Name] = $_.Name.Length
        }

        $objects | ForEach-Object {
            foreach ($column in $columns) {
                $value = [string]$_.$column
                
                # Calcule la longueur en se basant sur le texte du lien, pas l'URL complète
                if ($column -eq "Titre (Lien)" -and $value -match '\[(?<text>[^\]]*)\]') {
                    $length = $Matches.text.Length
                } else {
                    $length = $value.Length
                }

                if ($length -gt $columnWidths[$column]) {
                    $columnWidths[$column] = $length
                }
            }
        }

        $sb = [System.Text.StringBuilder]::new()
        $separator = if ($Compress) { '' } else { ' ' }
        $headerLine = @()
        $separatorLine = @()
        
        foreach ($column in $columns) {
            $headerText = $column.Replace(" (Lien)", "")
            $width = $columnWidths[$column]
            
            if ($Compress -or -not $PadHeader) {
                $headerLine += "$headerText"
                $separatorLine += ('-' * $headerText.Length) 
            } else {
                $headerLine += $headerText.PadRight($width)
                $separatorLine += ('-' * ($width)) 
            }
        }
        
        $null = $sb.AppendLine("$separator|$($headerLine -join "|")|$separator")
        $null = $sb.AppendLine("$separator|$($separatorLine -join "|")|$separator")

        $objects | ForEach-Object {
            $rowValues = @()
            foreach ($column in $columns) {
                $value = [string]$_.$column
                $width = $columnWidths[$column]
                
                if ($Compress) {
                    $rowValues += "$value"
                } else {
                    if ($column -eq "Titre (Lien)" -and $value -match '\[(?<text>[^\]]*)\]') {
                        $textLength = $Matches.text.Length
                        $padding = $width - $textLength
                        # La valeur doit être paddée à la fin de la chaîne complète du lien
                        $paddedValue = $value.PadRight($value.Length + $padding)
                        $rowValues += $paddedValue
                    } else {
                        $rowValues += $value.PadRight($width)
                    }
                }
            }
            $null = $sb.AppendLine("$separator|$($rowValues -join "|")|$separator")
        }

        $sb.ToString()
    }
}


# --- Génération du Tableau Markdown ---

if ($MarkdownData.Count -gt 0) {
    
    $MarkdownTable = $MarkdownData | Select-Object "Titre (Lien)", "Indice", "Niveau de durcissement", "Personne", "Niveau" | 
        ConvertTo-MarkdownTable -Compress -PadHeader

    $Header = "# Index des Fichiers Markdown"
    
    $Header, $MarkdownTable | Out-File -FilePath $OutputFile -Encoding UTF8 -Force
    
    Write-Host "✅ Tableau Markdown généré avec succès dans $OutputFile."
} else {
    Write-Host "⚠️ Aucun fichier Markdown trouvé ou aucune donnée extraite."
}