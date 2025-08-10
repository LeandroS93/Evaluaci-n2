echo "FROM nginx:alpine" > Dockerfile

echo "RUN rm -rf /usr/share/nginx/html/*" >> Dockerfile

echo "COPY index.html  /usr/share/nginx/html/" >> Dockerfile

echo "RUN sed -i 's/listen       80;/listen       8888;/' /etc/nginx/conf.d/default.conf" >> Dockerfile

echo "EXPOSE 8888" >> Dockerfile

docker build -t eva2 .
docker run -d -p 8888:8888 --name eva2 eva2
docker ps
