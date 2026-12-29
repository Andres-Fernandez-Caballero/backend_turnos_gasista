# Entorno de desarrollo

## Requisitos

- Docker Desktop o Docker Engine con Docker Compose.
- Visual Studio Code y la extensión [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers).

## Iniciar el proyecto

1. Clona el repositorio y abre la carpeta en VS Code.
2. Ejecuta **Dev Containers: Reopen in Container** desde la paleta de comandos (`Ctrl+Shift+P` / `Cmd+Shift+P`).
3. Espera a que VS Code construya el contenedor e instale las dependencias.

`vendor` y `node_modules` se guardan en volúmenes de Docker. En la terminal integrada del contenedor, prepara Laravel:

```bash
if [ ! -f .env ]; then
    cp .env.example .env
    php artisan key:generate
fi
php artisan migrate
```

La configuración predeterminada usa SQLite. Para usar MySQL, configura `.env` con `DB_CONNECTION=mysql`, `DB_HOST=db`, `DB_PORT=3306`, `DB_DATABASE=database`, `DB_USERNAME=root` y `DB_PASSWORD=root`, y ejecuta `php artisan migrate`.

En otra terminal, inicia Vite:

```bash
npm run dev -- --host 0.0.0.0
```

## Servicios

- Aplicación: [http://localhost:8000](http://localhost:8000)
- phpMyAdmin (MySQL, acceso automático de desarrollo con `root`/`root`): [http://localhost:8081](http://localhost:8081)
- Mailpit: [http://localhost:8025](http://localhost:8025)

## Git por usuario

Configura tu identidad dentro del contenedor; no se guarda en el repositorio:

```bash
git config --global user.name "Tu nombre"
git config --global user.email "tu-email-de-GitHub"
```

La autenticación con GitHub es independiente; puedes iniciarla desde VS Code. Si recreas el contenedor, quizá tengas que volver a configurar tu identidad.
