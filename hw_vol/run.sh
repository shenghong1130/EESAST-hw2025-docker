if [ $# -ne 1 ]; then
    echo "Usage: $0 [add|mul]"
    exit 1
fi

TARGET=$1

if [ "$TARGET" != "add" ] && [ "$TARGET" != "mul" ]; then
    echo "Error: only 'add' or 'mul' are supported."
    exit 1
fi

docker build -t hw-vol .

docker run --rm \
    -v "$(pwd)/src":/src \
    hw-vol \
    g++ -o /src/${TARGET} /src/${TARGET}.cpp

if [ "$TARGET" == "add" ]; then
    ./src/add 3 5
elif [ "$TARGET" == "mul" ]; then
    ./src/mul 3 5
fi