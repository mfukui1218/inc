FROM alpine:3.21

RUN apk update && apk upgrade && \
    apk add --no-cache mariadb mariadb-client openrc bash

RUN mkdir -p /var/lib/mysql /run/mysqld && \
    chown -R mysql:mysql /var/lib/mysql /run/mysqld

RUN mysql_install_db --user=mysql --datadir=/var/lib/mysql

COPY conf/mysql.conf /etc/my.cnf

COPY tools/setup.sh /usr/local/bin/setup.sh
RUN chmod +x /usr/local/bin/setup.sh

EXPOSE 3306

CMD ["/usr/local/bin/setup.sh"]
