# Site estático: não há etapa de build, então um único estágio basta.
FROM nginx:1.30.9-alpine3.24-slim

LABEL org.opencontainers.image.source="https://github.com/maiconsi/portifolio"

# A configuração muda menos que o site, por isso vem primeiro.
COPY nginx.conf /etc/nginx/nginx.conf
COPY site/ /usr/share/nginx/html/

# UID e GID numéricos sem privilégio (sem o GID, o grupo seria root); a porta 8080 não exige root.
USER 10001:10001

EXPOSE 8080

HEALTHCHECK --interval=10s --timeout=3s --start-period=5s --retries=3 \
  CMD ["wget", "-q", "-O", "/dev/null", "http://127.0.0.1:8080/"]

# Chama o nginx direto: os scripts de entrada da imagem oficial exigem escrita em /etc/nginx.
ENTRYPOINT ["nginx", "-e", "stderr"]
CMD ["-g", "daemon off;"]
