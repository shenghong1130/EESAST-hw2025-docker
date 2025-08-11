# 基础镜像使用ubuntu
FROM ubuntu:20.04

# 更新包并安装g++编译器
RUN apt-get update && apt-get install -y g++

# 设置工作目录
WORKDIR /app

# 复制src目录下的文件（.dockerignore会过滤掉*.exe）
COPY src/ .

# 编译两个C++文件
RUN g++ add.cpp -o add && g++ mul.cpp -o mul