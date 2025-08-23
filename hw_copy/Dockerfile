FROM ubuntu:20.04

# Add your commands here

# 安装 g++
RUN apt-get update && apt-get install -y g++ && rm -rf /var/lib/apt/lists/*

# 设置工作目录
WORKDIR /app/src

# 复制源码到容器
COPY src/ /app/src/

# 编译 add 和 mul
RUN g++ add.cpp -o add && g++ mul.cpp -o mul

# 默认运行 add
CMD ["./add", "3", "5"]
