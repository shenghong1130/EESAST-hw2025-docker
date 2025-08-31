#!/bin/bash
docker build -t hw_vol_img -f hw_vol/Dockerfile .
docker run --rm -v "$(pwd)/src":/host_src hw_vol_img bash -c "g++ /host_src/$1 -o /host_src/$2 && ./$2 $@"
#使用示例：
#bash hw_vol/run.sh add.cpp add 8 12
