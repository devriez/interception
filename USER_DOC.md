# User Documentation

## Services
The infrastructure provides the following:
* **NGINX**: The only entrypoint, supporting TLSv1.2 and TLSv1.3.
* **WordPress**: A pre-configured CMS running on PHP-FPM.
* **MariaDB**: The relational database for WordPress.

## Management
* **Start**: Run `make` in the root directory.
* **Stop**: Run `make down` to stop containers without deleting data.
* **Reset**: Run `make re` to wipe everything (including volumes) and restart.

## Accessing the Site
1.  Open your browser.
2.  Go to: [https://amoiseik.42.fr](https://amoiseik.42.fr)
3.  To access the admin panel: [https://amoiseik.42.fr/wp-admin](https://amoiseik.42.fr/wp-admin)

## Credentials
Credentials (passwords) are located in the `secrets/` folder. They are not stored in the repository for security reasons.

## Verification
To check if the services are running correctly:
```bash
docker ps
```
All containers should have the status Up
