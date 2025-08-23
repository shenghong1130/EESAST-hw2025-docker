FROM ubuntu:22.04

# 安装g++编译器和必要的工具
RUN apt-get update && \
    apt-get install -y g++ && \
    rm -rf /var/lib/apt/lists/*

# 设置工作目录
WORKDIR /app

# 复制源代码文件到容器中
COPY src/add.cpp ./
COPY src/mul.cpp ./

# 编译两个C++文件，生成可执行文件
RUN g++ -o add add.cpp && \
    g++ -o mul mul.cpp

# 设置容器启动时的默认命令（显示帮助信息）
CMD echo "请使用: docker run <container_name> [add|mul] <num1> <num2>"

# Add your commands here