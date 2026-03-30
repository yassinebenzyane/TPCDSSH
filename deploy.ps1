param(
    [string]$DockerUser,
    [string]$DockerToken
)

Write-Host "Connexion a Docker Hub..."
$DockerToken | docker login -u $DockerUser --password-stdin

Write-Host "Arret et suppression de l'ancien conteneur..."
docker stop flask_app 2>$null
docker rm flask_app 2>$null

Write-Host "Telechargement de la derniere image..."
docker pull "$DockerUser/flask_devops_demo:latest"

Write-Host "Lancement du nouveau conteneur..."
docker run -d --name flask_app -p 5000:5000 "$DockerUser/flask_devops_demo:latest"