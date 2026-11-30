#!/bin/sh
set -e

PORT="${PORT:-8080}"
sed -i "s/port=\"8080\"/port=\"${PORT}\"/g" "$CATALINA_HOME/conf/server.xml"

java -cp "/opt/carwash/init:/opt/carwash/lib/postgresql.jar" DbInit /opt/carwash/01-init.sql

exec "$CATALINA_HOME/bin/catalina.sh" run
