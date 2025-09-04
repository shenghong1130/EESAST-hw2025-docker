#!/bin/bash

docker build -t hw_vol -f hw_vol/Dockerfile .
mkdir -p mount
cp src/add.cpp mount/
cp src/mul.cpp mount/
docker run --rm -v $(pwd)/mounted_src:/app hw_vol bash -c "g++ -o /app/add /app/add.cpp && /app/add 5 3"
docker run --rm -v $(pwd)/mounted_src:/app hw_vol bash -c "g++ -o /app/mul /app/mul.cpp && /app/mul 5 3"
