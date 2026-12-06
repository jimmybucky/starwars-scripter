#!/bin/bash
sudo mkdir -p /var/lib/geminabox
sudo docker build --tag geminabox .
sudo docker run --name geminabox --detach \
 --publish 9292:9292 \
 --volume /var/lib/geminabox:/usr/src/app/data \
 --restart always \
 geminabox:latest

