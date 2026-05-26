#!/bin/bash

yum update -y

yum install docker -y
systemctl start docker
systemctl enable docker

# Redis

docker run -d --name redis redis

# Worker

docker run -d dockersamples/examplevotingapp_worker
