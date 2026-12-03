#!/bin/bash
# Se ejecuta SOLO la primera vez que arranca el contenedor (volumen vacío).
# Importa los datos de ejemplo en la base de datos "aulacarrega".
set -e

for coleccion in users chargers holidays class_schedule charging_schedules charging_history; do
  mongoimport \
    --username "$MONGO_INITDB_ROOT_USERNAME" \
    --password "$MONGO_INITDB_ROOT_PASSWORD" \
    --authenticationDatabase admin \
    --db aulacarrega --collection "$coleccion" \
    --jsonArray --file "/docker-entrypoint-initdb.d/$coleccion.json"
done
