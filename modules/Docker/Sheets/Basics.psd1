@{
    Command  = 'Show-DockerBasics'
    Alias    = 'dockerbasic'
    Synopsis = 'Install Docker Desktop, run containers, images, Compose, Buildx'
    Group    = 'CHEAT-SHEETS'
    Order    = 10
    Index    = 'Show-DockerCommands'
    Title    = 'DOCKER - THE BASICS'
    Prompt   = 'PS>'

    Sections = @(
        @{
            Title  = 'INSTALL (WINDOWS)'
            Rows   = @'
winget install -e --id Docker.DockerDesktop :: Installs Docker Desktop (CLI, Engine, Compose and Buildx are included). Start Docker Desktop from the Start menu afterwards.
docker version :: Client and server versions. If the server block is missing, Desktop is not running yet.
docker compose version :: Compose is a plugin now: docker compose ..., not the old docker-compose.exe
docker buildx version :: Buildx is included with Desktop
Note: WSL 2 is the usual backend. Needs a current Windows 10/11 Pro, Enterprise or Education, virtualization on in the BIOS, and enough RAM (8 GB+ recommended).
Note: Accept the Desktop subscription terms on first start. This page does not cover Windows Server container hosts.
'@
        }
        @{
            Title  = 'RUN AND LOOK'
            Rows   = @'
docker run --rm hello-world :: Pulls a tiny image, runs it once, removes the container (--rm)
docker run --name web -d -p 8080:80 nginx:alpine :: Detached web server; host port 8080 maps to 80 in the container
docker run -it --rm alpine sh :: Interactive shell in Alpine; remove the container when you exit
docker ps :: Running containers
docker ps -a :: All containers, including stopped
docker logs web :: Logs for that container (add -f to follow)
docker exec -it web sh :: Shell inside a running container (use bash if the image has it)
docker stop web :: Stop; docker start web to run it again
docker rm web :: Remove a stopped container
'@
        }
        @{
            Title  = 'IMAGES'
            Rows   = @'
docker pull nginx:alpine :: Download an image (or let run/build pull it)
docker images :: Images on this machine (also: docker image ls)
docker build -t myapp:1.0 . :: Build from the Dockerfile in this folder; tag myapp:1.0
docker buildx build -t myapp:1.0 . :: Same via Buildx (BuildKit). Prefer this for newer features
docker rmi myapp:1.0 :: Remove an image (no container may still use it)
docker image prune :: Remove dangling images
Note: Prefer small, pinned tags (nginx:1.27-alpine) over latest in real projects.
'@
        }
        @{
            Title  = 'COMPOSE (MULTI-CONTAINER)'
            Rows   = @'
docker compose up -d :: Start the stack in compose.yaml / docker-compose.yml in this folder (detached)
docker compose ps :: Containers in this project
docker compose logs -f :: Follow logs for the whole stack
docker compose exec web sh :: Exec into the service named web
docker compose down :: Stop and remove the project's containers (add -v to drop named volumes too)
Note: The old standalone docker-compose binary is legacy. Use the plugin: docker compose.
Note: Compose file key version: at the top is obsolete in Compose V2; leave it out on new files.
'@
        }
        @{
            Title  = 'NETWORKS AND VOLUMES (SHORT)'
            Rows   = @'
docker network ls :: Networks (bridge is the default for run)
docker network create appnet :: A user-defined bridge; attach containers with --network appnet
docker volume create appdata :: A named volume
docker run -d -v appdata:/var/lib/mysql --name db mysql:8 :: MySQL with data in that volume (set MYSQL_ROOT_PASSWORD in real use)
Note: Longer network and volume pages are coming. For multi-service apps prefer Compose.
'@
        }
        @{
            Title  = 'CLEANUP'
            Rows   = @'
docker ps -q | ForEach-Object { docker stop $_ } :: Stop every running container (PowerShell)
docker system df :: How much space images, containers and volumes use
docker system prune :: Remove stopped containers, unused networks and dangling images (asks for confirm)
docker system prune -a --volumes :: Aggressive: unused images and volumes too. Double-check first.
'@
        }
    )
}
