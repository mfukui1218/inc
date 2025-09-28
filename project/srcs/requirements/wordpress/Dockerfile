FROM alpine:3.21

RUN apk add --no-cache \
    php82-fpm \
	php82-cli \
    php82-mysqli \
	php82-opcache \
    php82-curl \
    php82-json \
    php82-mbstring \
    php82-xml \
    php82-gd \
    php82-session \
    php82-tokenizer \
    php82-phar \
    php82-openssl \
	php82-simplexml \
  	mariadb-client \
  	curl tar ca-certificates 

RUN addgroup -S nginx && adduser -S -G nginx nginx

RUN mkdir -p /var/www/html && chown -R nginx:nginx /var/www 

COPY conf/www.conf /etc/php82/php-fpm.d/www.conf 

COPY tools/setup.sh /usr/local/bin/setup.sh
RUN chmod +x /usr/local/bin/setup.sh   

EXPOSE 9000

ENTRYPOINT ["/usr/local/bin/setup.sh"]
CMD ["php-fpm7.4", "-F"]
