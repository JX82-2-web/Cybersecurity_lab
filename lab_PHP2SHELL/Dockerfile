FROM debian:bookworm

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    apache2 php php-cli php-curl php-sqlite3 sqlite3 \
    mariadb-server mariadb-client \
    openssh-server \
    sudo cron curl wget vim nano netcat-openbsd \
    procps iproute2 iputils-ping lsof net-tools gcc make gdb ltrace \
    python3 python3-venv ca-certificates unzip zip \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash appuser \
    && useradd -m -s /bin/bash report \
    && useradd -m -s /bin/bash zammad \
    && mkdir -p \
        /opt/internal-api \
        /opt/report-worker \
        /opt/zammad-vuln \
        /opt/zammad-vuln/app \
        /opt/zammad-vuln/app/hooks \
        /opt/zammad-vuln/app/plugins \
        /var/www/portal/data \
        /var/www/portal/storage \
        /var/log/internal-api \
        /var/log/report-worker \
        /var/log/zammad \
        /var/lib/report-worker/jobs \
        /var/lib/report-worker/output \
        /var/lib/report-worker/archive \
        /opt/zammad-vuln/queue \
        /run/sshd \
    && chown -R www-data:www-data /var/www/portal \
    && chown -R report:report \
        /opt/internal-api /opt/report-worker \
        /var/log/internal-api /var/log/report-worker \
        /var/lib/report-worker \
    && chown -R zammad:zammad \
        /opt/zammad-vuln /var/log/zammad \
    && chmod 750 /opt/internal-api /opt/report-worker \
    && chmod 755 /opt/zammad-vuln \
    && chmod 755 /opt/zammad-vuln/app \
    && chmod 755 /opt/zammad-vuln/app/hooks \
    && chmod 755 /opt/zammad-vuln/app/plugins \
    && chmod 733 /opt/zammad-vuln/queue \
    && printf 'report:princess\n' | chpasswd \
    && install -d -m 700 -o report -g report /home/report/.ssh

COPY web/ /var/www/portal/
COPY internal-api/ /opt/internal-api/
COPY report-worker/ /opt/report-worker/
COPY zammad-vuln/ /opt/zammad-vuln/
COPY apache/portal.conf /etc/apache2/sites-available/portal.conf
COPY mysql/init.sql /opt/mysql-init.sql
COPY mysql/legacy-reporting.conf /var/www/portal/data/legacy-reporting.conf
COPY mysql/mariadb.cnf /etc/mysql/mariadb.conf.d/60-northstar.cnf
COPY flags/user.txt /home/report/user.txt
COPY flags/root.txt /root/root.txt
COPY entrypoint.sh /entrypoint.sh
COPY ssh/sshd_config /etc/ssh/sshd_config

RUN a2dissite 000-default.conf \
    && a2ensite portal.conf \
    && a2enmod rewrite headers \
    && chmod +x /entrypoint.sh \
    && chmod 750 /opt/internal-api/server.sh /opt/report-worker/worker.sh \
    && chmod 755 /opt/zammad-vuln/privileged-service.sh \
    && chmod 755 /opt/zammad-vuln/bin/zammad-service.sh \
    && chmod 755 /opt/zammad-vuln/app/hooks \
    && chmod 755 /opt/zammad-vuln/app/plugins \
    && chmod 640 /var/www/portal/data/legacy-reporting.conf \
    && chown www-data:www-data /var/www/portal/data/legacy-reporting.conf \
    && chown report:report /home/report/user.txt \
    && chmod 400 /home/report/user.txt \
    && chown root:root /root/root.txt \
    && chmod 400 /root/root.txt \
    && chown -R www-data:www-data /var/www/portal \
    && chown -R report:report \
        /opt/internal-api /opt/report-worker \
        /var/log/internal-api /var/log/report-worker \
        /var/lib/report-worker \
    && chown -R zammad:zammad \
        /opt/zammad-vuln /var/log/zammad \
    && touch /var/log/zammad/service.log \
        /var/log/zammad/privileged-service.log \
    && chown -R zammad:zammad /opt/zammad-vuln /var/log/zammad \
    && chmod 644 /var/log/zammad/service.log \
        /var/log/zammad/privileged-service.log

EXPOSE 80 22

CMD ["/entrypoint.sh"]
