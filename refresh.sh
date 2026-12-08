#!/bin/bash
docker stop web
docker rm web
docker pull blockofcheese/cicd-apache:latest
docker run -d --name web --restart unless-stopped -p 80:80 blockofcheese/cicd-apache:latest