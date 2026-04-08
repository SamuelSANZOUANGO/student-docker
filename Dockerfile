# Image de base légère
FROM python:3.11-slim

# Variables d’environnement
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Dossier de travail
WORKDIR /app

# Installer Flask
RUN pip install --no-cache-dir flask

# Copier le code de l’API
COPY simple_api/app.py /app/app.py

# Exposer le port de l’API
EXPOSE 80

# Lancer l’API
CMD ["python", "app.py"]
