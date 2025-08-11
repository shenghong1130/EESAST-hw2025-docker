#!/bin/bash

# 构建镜像（-f指定Dockerfile路径，..为构建上下文，.dockerignore会自动生效）
docker build -t hw_copy_image -f Dockerfile ..

# 示例：运行add程序（传递参数1和2）
echo "运行add程序，参数1 2："
docker run --rm hw_copy_image ./add 1 2

# 示例：运行mul程序（传递参数3和4）
echo "运行mul程序，参数3 4："
docker run --rm hw_copy_image ./mul 3 4

# 提示：宿主机src目录的.exe文件不会被复制到镜像（因src/.dockerignore）
echo "提示：镜像中仅包含构建时编译的可执行文件，宿主机src/*.exe已被忽略"