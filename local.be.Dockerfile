FROM php:8.2-apache

# Install dependencies sistem
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libpq-dev \
    curl \
    ldap-utils \
    iputils-ping \
    netcat-traditional \
    libldap2-dev \
    && docker-php-ext-install pdo pdo_pgsql pgsql \
    && rm -rf /var/lib/apt/lists/*

# Enable LDAP extension
RUN docker-php-ext-configure ldap --with-libdir=lib/x86_64-linux-gnu/ \
    && docker-php-ext-install ldap

# (Opsional) Ubah nc default ke versi tradisional (lebih kompatibel)
RUN ln -sf /bin/nc.traditional /bin/nc

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Enable Apache mod_rewrite untuk Laravel
RUN a2enmod rewrite
