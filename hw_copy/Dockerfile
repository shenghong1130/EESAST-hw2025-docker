FROM ubuntu:20.04

RUN apt-get update && \
    apt-get install -y g++ && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY src/add.cpp src/mul.cpp ./

RUN g++ add.cpp -o add && g++ mul.cpp -o mul

CMD ["echo", "请指定要运行的程序，例如：./add 1 2 或 ./mul 3 4"]