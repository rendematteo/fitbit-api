"""
src/paths.py — Rutas centralizadas del proyecto.
"""
import os

# Raíz del proyecto (fitbit-personal/)
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

# Secretos (carpeta hermana: projects/.secrets/)
SECRETS_DIR = os.path.join(os.path.dirname(ROOT), ".secrets")

# Datos descargados (JSON)
DATA_DIR = os.path.join(ROOT, "data", "descargas_google_health")
