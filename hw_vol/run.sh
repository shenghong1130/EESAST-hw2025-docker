#!/bin/bash

echo "创建镜像中"
docker build -t my_hw_vol -f Dockerfile .

echo "请选择要编译的文件:"
echo "1. add.cpp"
echo "2. mul.cpp"
read -p "请输入选项: " option

case $option in
    1)
        src_file="add.cpp"
        output_file="add.out"
        ;;
    2)
        src_file="mul.cpp"
        output_file="mul.out"
        ;;
    *)
        echo "无效选项"
        exit 1
        ;;
esac

echo "请输入两个运行参数，用空格分隔"
read param1 param2

docker run --rm \
    -v "$(pwd)/../src:/work" \
    -v "$(pwd):/output" \
    my_hw_vol \
    bash -c "g++ /work/$src_file -o /output/$output_file"

echo "编译完成，开始运行程序..."
docker run --rm \
    -v "$(pwd):/output" \
    my_hw_vol \
    bash -c "/output/$output_file $param1 $param2"