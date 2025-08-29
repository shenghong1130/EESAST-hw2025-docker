# 使用官方Ubuntu镜像作为基础镜像
FROM ubuntu:24.04

# 更新包列表并安装g++编译器
RUN apt-get update && \
    apt-get install -y g++ && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# 设置工作目录
WORKDIR /app

# 将源代码复制到容器中
COPY src/ .

# 编译两个C++文件，生成可执行文件
RUN g++ -o add add.cpp
RUN g++ -o mul mul.cpp

# 设置默认启动命令
CMD ["./add"]