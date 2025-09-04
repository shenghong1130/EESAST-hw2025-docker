FROM ubuntu:20.04

RUN apt-get update && apt-get install -y g++
COPY src/add.cpp /app/add.cpp
COPY src/mul.cpp /app/mul.cpp
WORKDIR /app
RUN g++ add.cpp -o add
RUN g++ mul.cpp -o mul