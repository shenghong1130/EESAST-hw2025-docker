FROM ubuntu:20.04

# Add your commands here
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Shanghai
RUN ln -fs /usr/share/zoneinfo/$TZ /etc/localtime && \
    echo $TZ > /etc/timezone
RUN apt-get update && \
    apt-get install -y build-essential cmake ninja-build g++ && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
WORKDIR /app