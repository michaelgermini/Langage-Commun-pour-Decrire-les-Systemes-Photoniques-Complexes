# Script d'initialisation Git pour le projet
# Langage Commun pour Decrire les Systemes Photoniques Complexes

Write-Host "Initialisation du repository Git..." -ForegroundColor Green

# Vérifier si Git est installé
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Erreur: Git n'est pas installé ou n'est pas dans le PATH" -ForegroundColor Red
    exit 1
}

# Créer le fichier .gitignore s'il n'existe pas
if (-not (Test-Path .gitignore)) {
    Write-Host "Création du fichier .gitignore..." -ForegroundColor Yellow
    @"
# Fichiers système
.DS_Store
Thumbs.db
desktop.ini

# Éditeurs et IDE
.vscode/
.idea/
*.swp
*.swo
*~

# Fichiers temporaires
*.tmp
*.log
*.bak
*.cache

# Fichiers de compilation et build
build/
dist/
*.pdf
*.docx
*.tex.bak

# Environnements virtuels
venv/
.env
.env.local

# Fichiers sensibles
*.key
*.pem
secrets.json

# Sauvegardes et archives
*.orig
*.rej
*.zip
*.tar.gz

# Fichiers spécifiques à la documentation
*.aux
*.bbl
*.blg
*.fdb_latexmk
*.fls
*.synctex.gz
*.toc

# Node modules (si utilisation de docsify ou autres outils)
node_modules/
"@ | Out-File -FilePath .gitignore -Encoding UTF8
}

# Initialiser Git si ce n'est pas déjà fait
if (-not (Test-Path .git)) {
    Write-Host "Initialisation du repository Git..." -ForegroundColor Yellow
    git init
} else {
    Write-Host "Repository Git déjà initialisé" -ForegroundColor Green
}

# Configurer Git
Write-Host "Configuration de Git..." -ForegroundColor Yellow
git config user.name "michaelgermini"
git config user.email "michael@germini.info"

# Ajouter tous les fichiers
Write-Host "Ajout des fichiers au repository..." -ForegroundColor Yellow
git add .

# Créer le commit initial
Write-Host "Création du commit initial..." -ForegroundColor Yellow
git commit -m "Initial commit: Langage Commun pour Decrire les Systemes Photoniques Complexes"

# Configurer le remote
Write-Host "Configuration du remote GitHub..." -ForegroundColor Yellow
$remoteExists = git remote get-url origin 2>$null
if ($LASTEXITCODE -ne 0) {
    git remote add origin https://github.com/michaelgermini/Langage-Commun-pour-Decrire-les-Systemes-Photoniques-Complexes.git
} else {
    Write-Host "Remote 'origin' déjà configuré" -ForegroundColor Green
}

# Renommer la branche en main
Write-Host "Configuration de la branche main..." -ForegroundColor Yellow
git branch -M main

# Pousser vers GitHub
Write-Host "Poussage vers GitHub..." -ForegroundColor Yellow
Write-Host "Note: Vous devrez peut-être vous authentifier avec GitHub" -ForegroundColor Cyan
git push -u origin main

Write-Host "`nTerminé!" -ForegroundColor Green

