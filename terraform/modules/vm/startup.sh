#!/bin/bash
apt update
apt install -y docker.io docker-compose git

git clone https://github.com/anastasiakosh/infraterransible.git
cd infraterransible

docker-composse up -d
