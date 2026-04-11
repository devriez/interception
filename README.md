*This project has been created as part of the 42 curriculum by amoiseik.*

## Description
**Inception** is a System Administration project that introduces virtualization through **Docker**. The goal is to build a secure, orchestrated infrastructure using **Docker Compose**. Every service (NGINX, WordPress, and MariaDB) runs in its own container, built from a custom **Debian** base image.

## Project Design & Comparisons

### Virtual Machines vs Docker
While Virtual Machines virtualize hardware to run a full Guest OS, **Docker** virtualizes the OS kernel. This makes containers significantly faster and more resource-efficient. In this project, Docker allows us to isolate services like MariaDB and NGINX without the overhead of multiple full operating systems.

### Secrets vs Environment Variables
* **Environment Variables** (used via `.env`): Best for non-sensitive data like `DOMAIN_NAME` or `SQL_HOST`.
* **Docker Secrets**: Mandatory for sensitive data like `db_password.txt`. Secrets are stored securely and mounted into the container's memory (`/run/secrets/`), ensuring passwords never leak into the Docker images or logs.

### Docker Network vs Host Network
This project uses a custom **Docker Bridge Network**. Unlike the `host` network, which exposes all ports directly to the host's interface, a bridge network provides isolation. Only NGINX is exposed to the outside world on port 443, while MariaDB and WordPress communicate privately within the internal network.

### Docker Volumes vs Bind Mounts
The subject strictly forbids standard Bind Mounts for data. We use **Named Volumes** (`mariadb_data` and `wordpress_data`). These are managed by the Docker engine but configured via `driver_opts` to store data at `/home/amoiseik/data`. This satisfies the requirement for persistent host storage while following Docker best practices.

## Instructions
1.  **Preparation**: Ensure you have a `.env` file in `srcs/` and secret files in the `secrets/` directory.
2.  **Installation & Launch**:
    ```bash
    make all
    ```
    This command creates the necessary folders, updates `/etc/hosts`, builds the images, and starts the containers.
3.  **Stopping**:
    ```bash
    make down
    ```
4.  **Full Cleanup**:
    ```bash
    make fclean
    ```

## Resources
* [Docker Documentation](https://docs.docker.com/)
* [MariaDB Knowledge Base](https://mariadb.com/kb/en/)
* [Repo with describing how to set virtual maschint](https://github.com/codesshaman/inception)
* **AI Usage**: AI was extensively used as a learning and debugging assistant throughout this project. It helped clarify core virtualization concepts (Docker vs. VMs, Volumes vs. Bind Mounts) and provided guidance on setting up the infrastructure. Specifically, AI assisted in troubleshooting complex networking issues like the MariaDB "Host not allowed" (1130) error, refining the logic of `setup.sh` and `auto_config.sh` scripts, and ensuring the technical English documentation strictly followed the Version 5.2 requirements.