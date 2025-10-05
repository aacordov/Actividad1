# Pasos by Allan
docker build -t ruby-app .
docker run -d -p 4567:4567 ruby-app