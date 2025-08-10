cat <<EOF > Dockerfile
FROM nginx:alpine
RUN rm -rf /usr/share/nginx/html/*
COPY index.html /usr/share/nginx/html/
RUN sed -i 's/listen       80;/listen       8888;/' /etc/nginx/conf.d/default.conf
EXPOSE 8888
EOF

docker build -t eva2 .

docker run -d -p 8888:8888 --name eva2 eva2
<<<<<<< HEAD
=======

>>>>>>> midificacion
docker ps
