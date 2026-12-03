# 1. Imagen base: Linux Alpine con Node.js 26
FROM node:26-alpine
LABEL org.opencontainers.image.source=https://github.com/AlbaPastor53/discos-docker

# 2. Carpeta de trabajo dentro de la imagen
WORKDIR /app

# 3. Primero solo las dependencias, para aprovechar la caché de Docker
COPY backend/package.json backend/package-lock.json ./backend/
RUN cd backend && npm ci --omit=dev

# 4. Después, el resto del código
COPY backend ./backend
COPY frontend ./frontend

# 5. Ejecutar con un usuario sin privilegios (no root)
USER node

# 6. Documentar el puerto en el que escucha la app
EXPOSE 3000

# 7. Comando que se ejecuta al arrancar el contenedor
CMD ["node", "backend/server.js"]
