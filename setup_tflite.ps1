# Liste de URLs possibles pour la DLL (Windows x64)
$urls = @(
    "https://github.com/am15h/tflite_flutter_helper/raw/master/windows/tensorflowlite_c.dll",
    "https://github.com/hayat-isp/tflite_flutter_helper/raw/master/windows/tensorflowlite_c.dll", 
    "https://raw.githubusercontent.com/am15h/tflite_flutter_helper/master/windows/tensorflowlite_c.dll"
)

$outputDir = "build\windows\x64\runner\Debug"
$blobsDir = "$outputDir\blobs"
$commonFile = "$outputDir\tensorflowlite_c.dll"
$blobFile = "$blobsDir\libtensorflowlite_c-win.dll"

# Création des dossiers
New-Item -ItemType Directory -Force -Path $outputDir | Out-Null
New-Item -ItemType Directory -Force -Path $blobsDir | Out-Null

$success = $false

foreach ($url in $urls) {
    if ($success) { break }
    
    Write-Host "Tentative de téléchargement depuis : $url"
    try {
        Invoke-WebRequest -Uri $url -OutFile $commonFile -UserAgent "Mozilla/5.0"
        
        # Vérification de la taille (Une vraie DLL fait > 1 MB)
        $fileSize = (Get-Item $commonFile).Length
        if ($fileSize -gt 1000000) {
            Write-Host "Succès! Taille du fichier : $fileSize octets"
            $success = $true
        }
        else {
            Write-Host "Échec: Le fichier téléchargé est trop petit ($fileSize octets), probablement invalide."
        }
    }
    catch {
        Write-Host "Erreur lors du téléchargement : $_"
    }
}

if ($success) {
    # Copie vers le dossier blobs avec le bon nom
    Copy-Item -Path $commonFile -Destination $blobFile -Force
    Write-Host "DLL installée correctement dans : $blobFile"
}
else {
    Write-Host "ERREUR FATALE: Impossible de télécharger une DLL valide depuis aucune source."
}
