#!/bin/bash

docker build -t ubuntu-python .
docker-compose up -d 

printf "
1. do not forget to stop the container after finishing, run
-- docker-compose stop --

2. do not run: -- docker-compose down -- or your data will be lost.

3. you will have to install ansible on the master node
"