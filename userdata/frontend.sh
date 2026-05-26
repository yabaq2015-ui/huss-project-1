#!/bin/bash

yum update -y

yum install docker -y
systemctl start docker
systemctl enable docker

usermod -aG docker ec2-user

# Vote App

docker run -d -p 80:80 dockersamples/examplevotingapp_vote

# Result App

docker run -d -p 8080:80 dockersamples/examplevotingapp_result
