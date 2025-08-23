# Add your commands here
#!/bin/bash
set -e

# 构建镜像
docker build -t hw_vol -f hw_vol/Dockerfile .

# 编译 add.cpp 和 mul.cpp（输出到宿主机 src/ 目录）
docker run --rm -v $(pwd)/src:/app/src hw_vol g++ add.cpp -o add
docker run --rm -v $(pwd)/src:/app/src hw_vol g++ mul.cpp -o mul

# 运行宿主机上的可执行文件
echo "运行 add:"
./src/add 4 6

echo "运行 mul:"
./src/mul 4 6
