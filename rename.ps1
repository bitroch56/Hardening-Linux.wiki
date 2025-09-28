# Définir le répertoire de travail (le dossier où se trouvent les fichiers)
# Si vous exécutez le script dans le même dossier que les fichiers, vous pouvez utiliser "."
$DossierCible = "."

# Définir le motif de l'identifiant (32 caractères alphanumériques)
# Le motif ciblé est : [32 caractères hexadécimaux] + "." + "md"
# L'expression régulière est : [un motif de 32 caractères hexadécimaux] (capturé) + "\." + "md" + "$" (fin de chaîne)
# Mais pour simplifier et cibler uniquement l'ID, nous allons chercher le motif à supprimer.
# Le motif à remplacer est : 
# 1. Un espace (\s)
# 2. Le motif de 32 caractères ([\da-f]{32})
# 3. Le point d'extension (\.)
$RegexASupprimer = '\s[\da-f]{32}\.'

# Parcourir tous les fichiers .md dans le dossier cible
Get-ChildItem -Path $DossierCible -Filter "*.md" | ForEach-Object {
    # Récupérer le nom de fichier actuel
    $NomOriginal = $_.Name
    
    # Vérifier si le nom de fichier correspond au motif à supprimer
    if ($NomOriginal -match $RegexASupprimer) {
        
        # Supprimer le motif correspondant à l'ID (y compris l'espace et le point)
        # On remplace l'espace, les 32 caractères hexadécimaux et le point par rien ("")
        $NouveauNom = $NomOriginal -replace $RegexASupprimer, "." 
        # Note : On remplace le motif ' ID.' par juste '.' pour reconstituer l'extension

        # Afficher l'opération de renommage pour vérification
        Write-Host "Renommage : '$NomOriginal' -> '$NouveauNom'"
        
        # Renommer le fichier
        Rename-Item -Path $_.FullName -NewName $NouveauNom -Force
    }
}

Write-Host "`nOpération de renommage terminée."