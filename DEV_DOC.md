# Developer Documentation

## Environment Setup
* **OS**: Debian (Virtual Machine).
* **Prerequisites**: Docker, Docker Compose, and `sudo` privileges for folder creation.
* **Configuration**: All source files are located in the `srcs/` folder.
* **Secrets**: Ensure `secrets/` exists at the root with required `.txt` files.

## Build and Launch
The project uses a **Makefile** to automate `docker-compose` commands:
* `make prepare`: Sets up `/home/amoiseik/data` folders and `/etc/hosts`.
* `make build`: Builds custom images from Dockerfiles.
* `make up`: Runs the containers in detached mode.

## Container Management
* Access a container shell: `docker exec -it [container_id] bash`
* View logs: `docker logs [container_id]`

## Data Persistence
Data is stored on the host machine at:
* `/home/amoiseik/data/mariadb`
* `/home/amoiseik/data/wordpress`

We use **Named Volumes** with the `local` driver. Data persists even if containers are stopped or removed. Only `make fclean` will permanently delete this data.