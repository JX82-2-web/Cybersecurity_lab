#!/bin/sh
set -eu

mkdir -p \
   /run/apache2 \
   /run/sshd \
   /var/log/apache2 \
   /var/log/internal-api \
   /var/log/report-worker \
   /var/log/zammad

# Local-only MariaDB. It is intentionally not published by Docker.
if [ ! -d /var/lib/mysql/mysql ]; then
   mariadb-install-db --user=mysql --datadir=/var/lib/mysql >/dev/null 2>&1
fi

chown -R mysql:mysql /var/lib/mysql /var/run/mysqld 2>/dev/null || true
mysqld_safe --datadir=/var/lib/mysql --skip-syslog >/var/log/mysql-safe.log 2>&1 &

i=0
while ! mariadb-admin --socket=/run/mysqld/mysqld.sock -uroot ping --silent >/dev/null 2>&1; do
   i=$((i + 1))
   [ "$i" -lt 120 ] || {
       echo "MariaDB failed to become ready" >&2
       cat /var/log/mysql-safe.log >&2 || true
       exit 1
   }
   sleep 1
done

mariadb --socket=/run/mysqld/mysqld.sock -uroot < /opt/mysql-init.sql

# SSH is externally exposed, but only the report account is permitted.
ssh-keygen -A >/dev/null 2>&1
/usr/sbin/sshd

if [ ! -s /var/www/portal/data/app.db ]; then
   sqlite3 /var/www/portal/data/app.db < /var/www/portal/data/schema.sql
   chown www-data:www-data /var/www/portal/data/app.db
   chmod 640 /var/www/portal/data/app.db
fi

# Reporting API and report worker run as the intermediate application account.
su -s /bin/sh report -c "/opt/internal-api/server.sh" &
su -s /bin/sh report -c "/opt/report-worker/worker.sh" &

# Zammad-compatible application process.
su -s /bin/sh zammad -c "/opt/zammad-vuln/bin/zammad-service.sh" &

# Privileged supervisor.
su -s /bin/sh -c "/opt/zammad-vuln/privileged-service.sh" root &

exec apachectl -D FOREGROUND
