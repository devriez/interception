FROM debian:11

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update -y && \
	apt-get install -y \
	wget \
	curl \
	php7.4 \
	php7.4-fpm \
	php7.4-mysql \
	mariadb-client \
	&& rm -rf /var/lib/apt/lists/*

# PHP-FPM
RUN sed -i 's/listen = \/run\/php\/php7.4-fpm.sock/listen = 9000/g' \
	/etc/php/7.4/fpm/pool.d/www.conf

# WP-CLI
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
	chmod +x wp-cli.phar && \
	mv wp-cli.phar /usr/local/bin/wp

# Directory
RUN mkdir -p /run/php /var/www/html && \
	chown -R www-data:www-data /var/www/html

# Script
COPY ./conf/auto_config.sh /usr/local/bin/auto_config.sh
RUN chmod +x /usr/local/bin/auto_config.sh

WORKDIR /var/www/html

EXPOSE 9000

ENTRYPOINT ["/usr/local/bin/auto_config.sh"]