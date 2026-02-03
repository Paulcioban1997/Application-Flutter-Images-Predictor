import requests
import os
import shutil

import zipfile
import io

# Chemins ciblés
base_dir = r"build\windows\x64\runner\Debug"
blobs_dir = os.path.join(base_dir, "blobs")
target_file = os.path.join(blobs_dir, "libtensorflowlite_c-win.dll")

# Création des dossiers si nécessaire
os.makedirs(blobs_dir, exist_ok=True)

# URL de l'archive ZIP (plus fiable que le fichier seul)
ZIP_URL = "https://github.com/am15h/tflite_flutter_plugin/releases/download/v0.9.0/windows_dynamic_library.zip"

print(f"Téléchargement de l'archive ZIP...")

try:
    response = requests.get(ZIP_URL)
    if response.status_code == 200:
        z = zipfile.ZipFile(io.BytesIO(response.content))
        
        # On cherche le fichier dll dans le zip
        found = False
        for filename in z.namelist():
            if filename.endswith("tensorflowlite_c.dll"):
                print(f"Trouvé dans le zip : {filename}")
                source = z.open(filename)
                with open(target_file, 'wb') as f:
                    shutil.copyfileobj(source, f)
                found = True
                break
        
        if found:
            print(f"✅ SUCCÈS ! DLL installée : {target_file}")
            print("👉 Redémarre ton application maintenant.")
        else:
            print("❌ DLL non trouvée dans l'archive.")
    else:
        print(f"❌ Erreur de téléchargement ZIP : {response.status_code}")
except Exception as e:
    print(f"❌ Erreur Python : {e}")
