FROM nginx:1.27-alpine

# Remove configuração padrão do nginx
RUN rm /etc/nginx/conf.d/default.conf

# Copia configuração customizada com headers de segurança
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copia todos os arquivos estáticos do site
COPY css/        /usr/share/nginx/html/css/
COPY js/         /usr/share/nginx/html/js/
COPY lib/        /usr/share/nginx/html/lib/
COPY img/        /usr/share/nginx/html/img/
COPY docs/       /usr/share/nginx/html/docs/
COPY *.html      /usr/share/nginx/html/

# Permissões corretas (somente leitura para o nginx)
RUN chown -R nginx:nginx /usr/share/nginx/html && \
    chmod -R 755 /usr/share/nginx/html

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD wget -qO- http://localhost/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
