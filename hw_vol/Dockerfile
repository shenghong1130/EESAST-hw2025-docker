FROM ubuntu:22.04

# 安装g++编译器和必要的工具
RUN apt-get update && \
    apt-get install -y g++ && \
    rm -rf /var/lib/apt/lists/*

# 设置工作目录
WORKDIR /app

# 设置容器启动时的默认命令（显示帮助信息）
CMD echo "使用方法: docker run -v /path/to/src:/app <image_name> [add|mul] <num1> <num2>"