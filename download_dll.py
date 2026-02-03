import requests
import os
import shutil

urls = [
    "https://github.com/ValYouW/tflite-dist/releases/download/v2.16.1/tensorflowlite_c.dll",
    "https://github.com/am15h/tflite_flutter_plugin/releases/download/v0.10.0-dev.1/windows_x64_tensorflowlite_c.dll",
    "https://github.com/bloznelis/tflite_flutter_plugin/releases/download/v0.10.0/libtensorflowlite_c-win.dll",
    "https://github.com/am15h/tflite_flutter_helper/raw/master/windows/tensorflowlite_c.dll"
]

output_dir = r"build\windows\x64\runner\Debug"
blobs_dir = os.path.join(output_dir, "blobs")
common_file = os.path.join(output_dir, "tensorflowlite_c.dll")
blob_file = os.path.join(blobs_dir, "libtensorflowlite_c-win.dll")

os.makedirs(output_dir, exist_ok=True)
os.makedirs(blobs_dir, exist_ok=True)

success = False

print("Demarrage du telechargement...")

for url in urls:
    if success: break
    print(f"Essai avec: {url}")
    try:
        response = requests.get(url, stream=True)
        if response.status_code == 200:
            with open(common_file, 'wb') as f:
                for chunk in response.iter_content(chunk_size=8192):
                    f.write(chunk)
            
            size = os.path.getsize(common_file)
            print(f"Taille du fichier: {size} octets")
            
            if size > 1000000: # > 1MB
                print("Fichier valide !")
                success = True
            else:
                print("Fichier trop petit (probablement corrompu ou HTML).")
        else:
            print(f"Erreur HTTP: {response.status_code}")
    except Exception as e:
        print(f"Erreur: {e}")

if success:
    shutil.copy(common_file, blob_file)
    print(f"DLL copiee avec succes vers {blob_file}")
else:
    print("ECHEC TOTAL: Impossible de telecharger la DLL.")
