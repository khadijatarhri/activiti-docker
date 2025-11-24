# Activiti 6.0.0 avec Docker

Ce projet contient une configuration Docker pour exécuter Activiti 6.0.0 (outil BPMN) avec PostgreSQL.

## Prérequis

Avant de commencer, assurez-vous d'avoir installé sur votre machine :

### Pour Linux (Ubuntu/Debian)
- **Docker** : [Guide d'installation Linux](https://docs.docker.com/engine/install/ubuntu/)
- **Docker Compose** : [Guide d'installation](https://docs.docker.com/compose/install/)
- **Git** : `sudo apt install git`

### Pour Windows
- **Docker Desktop** : [Télécharger Docker Desktop pour Windows](https://docs.docker.com/desktop/install/windows-install/)
  - Docker Desktop inclut Docker Compose automatiquement
  - Nécessite Windows 10/11 64-bit Pro, Enterprise ou Education
  - Active WSL 2 (Windows Subsystem for Linux) pendant l'installation
- **Git** : [Télécharger Git pour Windows](https://git-scm.com/download/win)

## Installation

### 1. Cloner le projet

#### Linux
```bash
git clone https://github.com/khadijatarhi/activiti-docker.git
cd activiti-docker
```

#### Windows (PowerShell ou CMD)
```powershell
git clone https://github.com/khadijatarhi/activiti-docker.git
cd activiti-docker
```

### 2. Construire les images Docker

#### Linux
```bash
# Construire l'image Activiti (prend 2-3 minutes la première fois)
sudo docker-compose build
```

#### Windows (PowerShell ou CMD)
```powershell
# Construire l'image Activiti (prend 2-3 minutes la première fois)
docker-compose build
```

**Note Windows :** Pas besoin de `sudo`, exécutez PowerShell ou CMD normalement.

### 3. Démarrer les conteneurs

#### Linux
```bash
# Lancer Activiti et PostgreSQL
sudo docker-compose up -d
```

#### Windows
```powershell
# Lancer Activiti et PostgreSQL
docker-compose up -d
```

**Attendez 2-3 minutes** que les services démarrent complètement.

### 4. Vérifier que tout fonctionne

#### Linux
```bash
# Voir les logs en temps réel
sudo docker-compose logs -f activiti

# Vérifier les conteneurs actifs
sudo docker ps
```

#### Windows
```powershell
# Voir les logs en temps réel
docker-compose logs -f activiti

# Vérifier les conteneurs actifs
docker ps
```

### 5. Accéder à Activiti

Ouvrez votre navigateur (Windows ou Linux) et allez à :

- **Activiti App** : http://localhost:8080/activiti-app
- **Activiti Admin** : http://localhost:8080/activiti-admin

**Identifiants par défaut :**
- Username : `admin`
- Password : `admin`

## Commandes utiles

### Arrêter les conteneurs

#### Linux
```bash
sudo docker-compose stop
```

#### Windows
```powershell
docker-compose stop
```

### Redémarrer les conteneurs

#### Linux
```bash
sudo docker-compose restart
```

#### Windows
```powershell
docker-compose restart
```

### Voir les logs

#### Linux
```bash
# Logs d'Activiti
sudo docker-compose logs -f activiti

# Logs de PostgreSQL
sudo docker-compose logs -f postgres
```

#### Windows
```powershell
# Logs d'Activiti
docker-compose logs -f activiti

# Logs de PostgreSQL
docker-compose logs -f postgres
```

### Arrêter et supprimer les conteneurs

#### Linux
```bash
sudo docker-compose down
```

#### Windows
```powershell
docker-compose down
```

### Arrêter et supprimer TOUT (y compris les données)

#### Linux
```bash
sudo docker-compose down -v
```

#### Windows
```powershell
docker-compose down -v
```

## Structure du projet
```
activiti-docker/
├── Dockerfile              # Configuration de l'image Activiti
├── docker-compose.yml      # Orchestration des services
├── activiti-6.0.0/        # Fichiers Activiti
│   └── wars/              # Applications WAR
└── README.md              # Ce fichier
```

## Résolution des problèmes

### Le port 8080 est déjà utilisé

Modifiez le fichier `docker-compose.yml` :
```yaml
ports:
  - "9090:8080"  # Utiliser le port 9090 au lieu de 8080
```

Puis redémarrez et accédez à : http://localhost:9090/activiti-app

#### Linux
```bash
sudo docker-compose down
sudo docker-compose up -d
```

#### Windows
```powershell
docker-compose down
docker-compose up -d
```

### Activiti ne démarre pas

#### Linux
```bash
# Vérifier les logs pour voir l'erreur
sudo docker-compose logs activiti

# Redémarrer proprement
sudo docker-compose down
sudo docker-compose up -d
```

#### Windows
```powershell
# Vérifier les logs pour voir l'erreur
docker-compose logs activiti

# Redémarrer proprement
docker-compose down
docker-compose up -d
```

### Réinitialiser complètement

#### Linux
```bash
# Supprimer tout et recommencer
sudo docker-compose down -v
sudo docker-compose build --no-cache
sudo docker-compose up -d
```

#### Windows
```powershell
# Supprimer tout et recommencer
docker-compose down -v
docker-compose build --no-cache
docker-compose up -d
```

### Problèmes spécifiques Windows

#### Docker Desktop ne démarre pas
- Vérifiez que la virtualisation est activée dans le BIOS
- Vérifiez que WSL 2 est installé : `wsl --install` dans PowerShell (Admin)
- Redémarrez votre ordinateur

#### "Cannot connect to Docker daemon"
- Assurez-vous que Docker Desktop est lancé
- Regardez l'icône Docker dans la barre des tâches (doit être verte)

#### Erreur "drive not shared"
- Docker Desktop → Settings → Resources → File Sharing
- Ajoutez le lecteur où se trouve votre projet (ex: C:\)

### Problèmes spécifiques Linux

#### "Permission denied" lors de l'utilisation de Docker
```bash
# Ajouter votre utilisateur au groupe docker
sudo usermod -aG docker $USER

# Se déconnecter et reconnecter, ou exécuter :
newgrp docker

# Maintenant vous pouvez utiliser docker sans sudo
docker-compose up -d
```

## Technologies utilisées

- **Activiti 6.0.0** : Moteur BPMN pour la gestion des processus métier
- **Apache Tomcat 8.5** : Serveur d'applications Java
- **PostgreSQL 12** : Base de données relationnelle
- **Docker** : Conteneurisation
- **Docker Compose** : Orchestration multi-conteneurs

## Compatibilité

| OS | Version minimale | Docker Desktop requis |
|----|------------------|----------------------|
| Windows 10/11 | 64-bit Pro/Enterprise/Education | Oui |
| Ubuntu | 18.04+ | Non |
| Debian | 10+ | Non |
| macOS | 10.15+ | Oui |

## Ressources

- [Documentation Activiti](https://www.activiti.org/userguide/)
- [Guide BPMN 2.0](https://www.bpmn.org/)
- [Documentation Docker](https://docs.docker.com/)
- [Docker Desktop pour Windows](https://docs.docker.com/desktop/windows/)
- [WSL 2 Installation](https://docs.microsoft.com/en-us/windows/wsl/install)

## Auteur

Khadija Tarhi - [@khadijatarhi](https://github.com/khadijatarhi)

## Licence

Ce projet est sous licence MIT.

---

## Aide rapide - Tableau de comparaison des commandes

| Action | Linux | Windows |
|--------|-------|---------|
| Construire | `sudo docker-compose build` | `docker-compose build` |
| Démarrer | `sudo docker-compose up -d` | `docker-compose up -d` |
| Arrêter | `sudo docker-compose stop` | `docker-compose stop` |
| Logs | `sudo docker-compose logs -f` | `docker-compose logs -f` |
| Supprimer | `sudo docker-compose down` | `docker-compose down` |
| Lister conteneurs | `sudo docker ps` | `docker ps` |
