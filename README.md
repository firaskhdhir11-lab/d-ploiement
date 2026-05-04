# Projet Application Web Full‑Stack (Laboratoire)

Ce dépôt contient une application trois-tiers complète (frontend, backend, base de données) qui implémente les objectifs du laboratoire.

## 📁 Structure du projet
```
/ (racine)
  ├── backend/           # code Node.js + Dockerfile multi-stage
  ├── frontend/          # site statique + Dockerfile nginx
  ├── db/                # scripts d'initialisation SQL
  ├── docker-compose.yml
  ├── .env               # variables d'environnement
  └── README.md          # documentation
```

## 🛠 Technologies choisies
- **Frontend** : HTML/CSS/JavaScript vanilla servi par `nginx:alpine`.
- **Backend** : Node.js + Express, connexion PostgreSQL via `pg`.
- **Base de données** : PostgreSQL 15 (image officielle).
- **Ressource** : thématique "gestionnaire de tâches" (tasks).

## ⚙️ Scripts d'initialisation
La base de données est créée avec le script `db/init.sql`, monté dans `/docker-entrypoint-initdb.d/` pour insérer un schéma et quelques entrées de test.

## 🚀 Démarrage rapide
1. Copier `.env` et ajuster les valeurs si nécessaire.
2. Construire et lancer les conteneurs :
   ```bash
   docker-compose up --build -d
   ```
3. Vérifier les services :
   ```bash docker-c
  ompose ps
   ```
4. Accéder à l'interface : http://localhost:8080

> Le frontend ne communique jamais directement avec PostgreSQL ; il passe systématiquement par l'API backend.

## 🔍 Tests et validation
Voici la liste des tests à effectuer (voir cahier d'exigences Partie 6.2) :

1. **Connectivité Base de Données**
   - Ouvrir un shell dans le conteneur backend :
     ```bash
     docker exec -it $(docker-compose ps -q backend) sh
     psql "postgres://${DB_USER}:${DB_PASSWORD}@database/${DB_NAME}" -c 'SELECT 1'
     ```
   - La requête doit retourner `1`.

2. **API Backend**
   - Health check :
     ```bash
     curl http://localhost:3000/health
     ```
   - Récupération des tâches :
     ```bash
     curl http://localhost:3000/api/tasks
     ```
   - Ajout et suppression de tâches.

3. **Frontend**
   - Aller sur http://localhost:8080, vérifier l'affichage des tâches.
   - Tester le formulaire pour ajouter/modifier/supprimer.

4. **Isolation Réseau**
   - Depuis le conteneur frontend, tenter de joindre la base :
     ```bash
     docker exec -it $(docker-compose ps -q frontend) sh
     curl http://database:5432
     ```
   - La connexion doit échouer (réseau isolé).

5. **Persistance des données**
   - Ajouter une tâche via l'interface.
   - Arrêter tout (`docker-compose down`), relancer puis vérifier que la tâche persiste.

6. **Limites de ressources**
   - `docker stats` montre les conteneurs respectant les limites CPU/Mémoire configurées.

7. **Health checks**
   - `docker inspect` doit indiquer l'état `"Healthy"` pour chaque service.
   - Arrêter volontairement la base et observer le comportement.

> Des captures d'écran illustrant tous ces points doivent être insérées dans un dossier `screenshots/`.

## 🔧 Commandes utiles
- `docker-compose logs -f` – suivre les journaux.
- `docker-compose down --volumes` – supprimer les données persistantes.
- `docker network ls` / `docker volume ls` – vérifier l'existence des ressources.

## 📝 Fichiers importants
- **backend/Dockerfile** : build multi-stage, utilisateur non-root, healthcheck.
- **frontend/Dockerfile** : serveur nginx, substitution d'env, healthcheck.
- **.dockerignore** dans chaque sous-projet.
- **docker-compose.yml** : définition des services, réseaux, volumes, limites.

## ✅ Points de réflexion
- Le multi-stage build réduit la taille des images et cache les dépendances de développement.
- Les variables d'environnement rendent la configuration portable et déployable.
- La segmentation réseau empêche le frontend d'accéder directement à la base, respectant le principe de moindre privilège.
- L'utilisation d'un volume nommé garantit la persistance au redémarrage.

---

*Ce README doit être complété par des captures d'écran et des résultats réels obtenus lors des tests.*

---

## 📦 Publication sur GitHub
1. Initialisez le dépôt localement :
   ```bash
   cd d:\\deploiement
   git init
   git add .
   git commit -m "Initial commit: projet full-stack"
   ```
2. Créez un dépôt distant sur GitHub (via l'interface web) et copiez l'URL HTTPS.
3. Ajoutez le remote et poussez :
   ```bash
   git remote add origin https://github.com/<votre‑utilisateur>/<nom‑du‑repo>.git
   git branch -M main
   git push -u origin main
   ```
4. Mettre à jour le README avec un badge, par exemple :
   ```markdown
   [![GitHub Repo stars](https://img.shields.io/github/stars/<votre-utilisateur>/<nom-du-repo>?style=social)](https://github.com/<votre-utilisateur>/<nom-du-repo>)
   ```

> Une fois le dépôt en ligne, les collègues et évaluateurs pourront cloner, examiner l'historique et lancer l'application.

