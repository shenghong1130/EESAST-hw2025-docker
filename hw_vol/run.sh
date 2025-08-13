# Add your commands here
docker build -t compiler_image -f hw_vol/Dockerfile .
mkdir -p bin

docker run --rm -v "$(pwd)/src:/app/src" -v "$(pwd)/bin:/app/bin" compiler_image \
    sh -c "cd /app && g++ src/add.cpp -o bin/add && bin/add $1 $2"

docker run --rm -v "$(pwd)/src:/app/src" -v "$(pwd)/bin:/app/bin" compiler_image \
    sh -c "cd /app && g++ src/mul.cpp -o bin/mul && bin/mul $1 $2"

ls -lh bin/