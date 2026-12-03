# MongoDB 7.0 sobre la imagen oficial
FROM mongo:7.0
LABEL org.opencontainers.image.source=https://github.com/AlbaPastor53/discos-docker

# Los datos y el script de carga, en la carpeta que MongoDB ejecuta al inicializarse
COPY *.json 01-importar-discos.sh /docker-entrypoint-initdb.d/
