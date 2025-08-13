# Add your commands here
docker build -t add_mul -f hw_copy/Dockerfile .
docker run --rm add_mul /test/add "$1" "$2"