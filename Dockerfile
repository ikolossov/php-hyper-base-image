# ---------- runtime ----------
FROM phpswoole/swoole:php8.4-alpine AS runtime

COPY --from=mlocati/php-extension-installer:2 /usr/bin/install-php-extensions /usr/local/bin/
RUN install-php-extensions pdo_pgsql redis opcache pcntl \
 && rm -f /usr/local/bin/install-php-extensions

RUN apk add --no-cache tzdata
ENV TZ=Asia/Almaty

RUN mv "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"
COPY opcache.ini "$PHP_INI_DIR/conf.d/zz-opcache.ini"

WORKDIR /app

# ---------- builder ----------
FROM runtime AS builder
RUN apk add --no-cache git unzip
COPY --from=composer:2.8 /usr/bin/composer /usr/local/bin/
ENV COMPOSER_ALLOW_SUPERUSER=1 \
    COMPOSER_MEMORY_LIMIT=-1 \
    COMPOSER_NO_INTERACTION=1