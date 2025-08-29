FROM ubuntu:24.04

# 更新包列表并安装g++编译器
RUN apt-get update && \
    apt-get install -y g++ && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# 设置工作目录
WORKDIR /app

# 设置默认命令为bash，方便交互式使用
CMD ["/bin/bash"]