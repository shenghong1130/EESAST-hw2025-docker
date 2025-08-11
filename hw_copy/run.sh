#!/bin/bash

docker build -t hw_copy_image -f hw_copy/Dockerfile .

echo "运行 add 1 + 2："
docker run --rm hw_copy_image ./add 1 2

echo "运行 mul 3 * 4："
docker run --rm hw_copy_image ./mul 3 4