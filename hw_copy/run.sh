# Add your commands here
#!/bin/bash

# 构建Docker镜像（自定义镜像名为：ubuntu-calculator，即由ubuntu延申的镜像）
docker build -t ubuntu-calculator:latest -f hw_copy/Dockerfile .

# 运行容器，执行加法程序
echo "运行加法程序:"
docker run --rm ubuntu-calculator ./add

# 运行容器，执行乘法程序
echo "运行乘法程序:"
docker run --rm ubuntu-calculator ./mul