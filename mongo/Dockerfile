# MongoDB 7.0 sobre la imagen oficial
FROM mongo:7.0

# Los datos y el script de carga, en la carpeta que MongoDB ejecuta al inicializarse
COPY *.json 01-importar-discos.sh /docker-entrypoint-initdb.d/
