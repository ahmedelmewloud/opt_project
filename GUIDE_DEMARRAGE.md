# Guide du projet — Pipeline Santé (Docker)

## 1. Contenu du paquet

| Fichier | Rôle |
|---|---|
| `Dockerfile` | Construit une image contenant Jupyter + Spark + Java (déjà préconfigurés) + le driver JDBC PostgreSQL + psycopg2. |
| `docker-compose.yml` | Démarre **deux conteneurs** : une base PostgreSQL, et un serveur Jupyter connecté dessus. |
| `Projet_Pipeline_Sante.ipynb` | Le notebook du projet (adapté pour fonctionner automatiquement dans Docker). |
| `centres_sante.csv`, `consultations.csv` | Les données brutes. |
| `vue_synthetique_centres_sante.csv` | Le résultat déjà généré (30 centres), pour référence. |
| `GUIDE_DEMARRAGE.md` | Ce document. |

Tous ces fichiers doivent être **dans le même dossier**.

---

## 2. Installer Docker Desktop

Lancer Docker Desktop et attendre qu'il affiche **"Engine running"**.

---

## 3. Démarrer l'environnement

Ouvrir un terminal et se placer dans le dossier du projet (celui contenant `Dockerfile`, `docker-compose.yml`, etc.) :


docker compose up -d --build


Vérifier que tout tourne :


docker compose ps


Tu dois voir deux conteneurs `sante_postgres` et `sante_jupyter` avec le statut `Up` (et `healthy` pour Postgres).

---

## 4. Ouvrir le notebook dans VS Code

1. Ouvrir `Projet_Pipeline_Sante.ipynb`.
2. En haut à droite du notebook, cliquer sur **"Select Kernel"**.
3. Choisir **"Select Another Kernel..." → "Existing Jupyter Server..."**.
4. Entrer l'adresse : `http://localhost:8888` — le mot de passe est : password
5. Sélectionner le kernel Python proposé (ex. `Python 3 (ipykernel)`).
6. **Run All** (ou `Ctrl+Shift+P` → "Run All Cells").

Le notebook va : créer les tables PostgreSQL, importer les CSV, démarrer Spark, lire les données via JDBC, transformer, analyser les performances, puis écrire `vue_synthetique_centres_sante.csv` dans le même dossier.

---

## 5. Comment ça marche

- `docker-compose.yml` démarre un conteneur **PostgreSQL** (image officielle `postgres:16`) et un conteneur **Jupyter/Spark** (construit depuis le `Dockerfile`), reliés sur un réseau Docker interne.
- Le notebook se connecte à PostgreSQL via le nom du service Docker `postgres` (variable d'environnement `PG_HOST=postgres`, injectée automatiquement par `docker-compose.yml`) — pas besoin de configurer d'adresse IP.
- Le dossier courant est monté dans le conteneur Jupyter (`./:/home/jovyan/work`), donc tout fichier ajouté ou modifié sur la machine Windows est immédiatement visible dans le notebook, et inversement (le CSV de sortie apparaît directement dans le dossier Windows).
- Les données de PostgreSQL sont conservées dans un volume Docker nommé (`pgdata`), donc elles survivent au redémarrage des conteneurs (`docker compose restart`).

---

## 6. Arrêter l'environnement


docker compose stop


Arrête les conteneurs sans rien supprimer (les données PostgreSQL restent). Pour reprendre : `docker compose start`.