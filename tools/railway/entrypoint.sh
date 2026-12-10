#!/bin/sh
set -e

PORT="${PORT:-8080}"
sed -i "s/port=\"8080\"/port=\"${PORT}\"/g" "$CATALINA_HOME/conf/server.xml"

java -cp "/opt/carwash/init:/opt/carwash/lib/postgresql.jar" DbInit /opt/carwash/01-init.sql

# La app calcula "hora actual" y "es hoy" con LocalTime/LocalDate.now(), que usan la zona
# por defecto de la JVM. Railway corre en UTC y el negocio opera en Peru (UTC-5): sin esto,
# las franjas se bloquean 5 horas antes de tiempo y, pasadas las 19:00 hora Peru, el servidor
# ya esta en "manana" y ofrece horarios del dia como si fueran futuros.
# APP_TIMEZONE permite ajustarlo desde Railway sin tocar la imagen (default America/Lima).
export CATALINA_OPTS="${CATALINA_OPTS} -Duser.timezone=${APP_TIMEZONE:-America/Lima}"

exec "$CATALINA_HOME/bin/catalina.sh" run
