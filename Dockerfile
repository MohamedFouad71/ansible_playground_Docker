FROM ubuntu:latest

RUN apt-get update && \
    apt-get install -y python3 openssh-server sudo && \
    rm -rf /var/lib/apt/lists/*

RUN useradd -m user && \
    echo "user ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers
USER user

WORKDIR /home/user