#!/bin/bash

docker build -t hw_vol_image -f hw_vol/Dockerfile .

echo "编译并运行 add 5 + 6"
docker run --rm -v $(pwd)/src:/workspace hw_vol_image sh -c "g++ add.cpp -o add && chmod +x add && ./add 5 6"

echo "编译并运行 mul 7 * 8"
docker run --rm -v $(pwd)/src:/workspace hw_vol_image sh -c "g++ mul.cpp -o mul && chmod +x mul && ./mul 7 8"
