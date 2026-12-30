# Utilisation d'une image Nginx légère
FROM nginx:alpine

# Suppression de la page par défaut de Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copie du site web dans le répertoire Nginx
COPY . /usr/share/nginx/html/

# Exposition du port HTTP
EXPOSE 80

# Démarrage de Nginx au premier plan
CMD ["nginx", "-g", "daemon off;"]