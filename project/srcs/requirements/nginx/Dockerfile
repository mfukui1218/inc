# srcs/requirements/nginx/Dockerfile
FROM alpine:3.21

RUN apk update && apk add --no-cache nginx openssl curl bash

# 必要ディレクトリ
RUN mkdir -p /etc/nginx/ssl /var/www/html /var/log/nginx /run/nginx

# 証明書生成＆起動スクリプトを配置（ビルド時は実行しない）
COPY tools/setup_ssl.sh /usr/local/bin/setup_ssl.sh
RUN chmod +x /usr/local/bin/setup_ssl.sh 

# 設定ファイル
COPY conf/nginx.conf /etc/nginx/nginx.conf
COPY conf/default.conf /etc/nginx/conf.d/default.conf

# 権限（Alpineはnginxユーザが入る）
RUN chown -R nginx:nginx /var/lib/nginx /var/log/nginx /run/nginx /var/www/html

EXPOSE 443

# 起動時にスクリプトを実行（中で証明書生成→nginx起動）
CMD ["/usr/local/bin/setup_ssl.sh"]
