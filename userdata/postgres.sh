#!/bin/bash

yum update -y

amazon-linux-extras enable postgresql14

yum install postgresql-server -y

postgresql-setup initdb

systemctl enable postgresql
systemctl start postgresql
