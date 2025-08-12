#!/bin/bash
echo "创建镜像中"
docker build -t my_hw_copy -f Dockerfile .. 

echo "请选择要执行的操作:"
echo "1. 加法"
echo "2. 乘法"
read -p "请输入选项: " option

echo "请输入两个数字:"
read -p "第一个数字: " num1
read -p "第二个数字: " num2

if [ "$option" -eq 1 ]; then
    echo "启动容器，执行加法操作"
    docker run --rm my_hw_copy /app/add $num1 $num2
elif [ "$option" -eq 2 ]; then
    echo "启动容器，执行乘法操作"
    docker run --rm my_hw_copy /app/mul $num1 $num2
else
    echo "无效选项"
fi