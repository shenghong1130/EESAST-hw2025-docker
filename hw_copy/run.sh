# Add your commands here
#!/bin/bash
set -e

# 构建镜像
docker build -t hw_copy -f hw_copy/Dockerfile .

echo "运行 add:"
docker run --rm hw_copy ./add 3 5

echo "运行 mul:"
docker run --rm hw_copy ./mul 7 8
