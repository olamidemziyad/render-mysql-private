FROM mysql:8.0

# Définir le port par défaut de MySQL
EXPOSE 3306

# Optionnel : copier un script d'initialisation .sql
# COPY ./init.sql /docker-entrypoint-initdb.d/
