# alexandrutone.com

Personal website of Alexandru Tone (https://alexandrutone.com/).

## Stack

PHP 8.2+ (Docker image uses 8.5), Symfony 7.4, Doctrine ORM, Twig, MySQL 5.7,
Apache + PHP-FPM, Bootstrap 3 / jQuery on the front end.

## Run locally

Requirements: Docker and Docker Compose.

1. Create the environment file and adjust it:
   ```bash
   cp .env_sample .env
   ```
   Set `APP_ENV`, `APP_SECRET` and the database values. For the bundled MySQL container:
   ```
   DB_USER=sf4
   DB_PASSWORD=sf4
   DB_HOST=mysql
   DB_PORT=3306
   DB_NAME=sf4
   DATABASE_URL="mysql://sf4:sf4@mysql:3306/sf4?serverVersion=5.7&charset=utf8mb4"
   ```
   `.env` is git-ignored; never commit it.
2. Start the containers:
   ```bash
   docker compose up -d --build
   ```
3. Install dependencies:
   ```bash
   docker compose exec php bash -c "cd /home/wwwroot/sf4 && composer install"
   ```
4. Open http://localhost:8000/

| Service | URL |
|---------|-----|
| Website | http://localhost:8000 |
| MySQL (from host) | `127.0.0.1:3307` |

Clear the cache after changing config or templates if pages look stale:
```bash
docker compose exec php php /home/wwwroot/sf4/bin/console cache:clear
```
