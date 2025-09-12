FROM ubuntu:20.04

COPY src /app
WORKDIR /app
RUN apt-get update && \
apt-get install -y g++ && \
g++ ./src/add.cpp -o add && \
g++ ./src/mul.cpp -o mul
