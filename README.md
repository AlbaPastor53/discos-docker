# AulaCarrega: aplicación Node.js + MongoDB con Docker

Aplicación web (Express + MongoDB) para gestionar el acceso al punto de recarga del instituto. El frontend se sirve desde la misma aplicación.

Las imágenes están publicadas en GitHub Container Registry:

- `ghcr.io/albapastor53/discos-app:1.0`: la aplicación.
- `ghcr.io/albapastor53/discos-mongo:1.0`: MongoDB 7.0 con datos de ejemplo.

## Requisitos

Solo Docker (con Docker Compose). No hace falta instalar Node.js ni MongoDB.

## Puesta en marcha

```bash
git clone https://github.com/AlbaPastor53/discos-docker.git
cd discos-docker
cp .env.example .env
# Edita .env y pon tu propia contraseña y secreto JWT.
# Evita los caracteres @ : / ? # en la contraseña.
docker compose pull
docker compose up -d
```

Abre http://localhost:3000

## Credenciales de prueba

- Administrador: NIA `ADMIN001`, matrícula `0000AAA`, contraseña `Admin1234`.
- Cliente demo: NIA `DEMO001`, matrícula `000DEM`, contraseña `Demo1234`.

## Parar

```bash
docker compose down      # para y borra los contenedores; los datos se conservan
docker compose down -v   # borra también el volumen y vuelve a los datos iniciales
```
