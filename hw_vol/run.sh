#!/bin/bash

# 构建镜像
docker build -t hw_vol_image -f Dockerfile ..

# 示例：编译并运行add程序（挂载宿主机src目录到容器）
echo "编译并运行add程序，参数5和6："
docker run --rm -v $(pwd)/../src:/workdir hw_vol_image sh -c "g++ add.cpp -o add && ./add 5 6"

# 示例：编译并运行mul程序（参数7和8）
echo "编译并运行mul程序，参数7和8："
docker run --rm -v $(pwd)/../src:/workdir hw_vol_image sh -c "g++ mul.cpp -o mul && ./mul 7 8"

# 提示：宿主机src目录生成的可执行文件（add/mul）会被.gitignore忽略
echo "提示：宿主机src目录的可执行文件已被.gitignore过滤，不会提交到Git"