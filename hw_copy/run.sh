#!/bin/bash
docker build -t hw_copy_img -f hw_copy/Dockerfile .
docker run --rm hw_copy_img ./$1 "${@:2}"
#使用示例：
#bash hw_copy/run.sh add 1 2