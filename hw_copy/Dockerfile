FROM ubuntu:20.04

RUN apt-get update && apt-get install -y g++ && rm -rf /var/lib/apt/lists/*

COPY ../src/add.cpp /app/add.cpp
COPY ../src/mul.cpp /app/mul.cpp

RUN g++ /app/add.cpp -o /app/add
RUN g++ /app/mul.cpp -o /app/mul
