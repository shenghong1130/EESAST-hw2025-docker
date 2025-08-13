FROM ubuntu:20.04

# Add your commands here
COPY src /test
WORKDIR /test
RUN ln -fs /usr/share/zoneinfo/Asia/Shanghai /etc/localtime && \
    export DEBIAN_FRONTEND=noninteractive && \
       apt-get update && \
       apt-get install -y build-essential cmake ninja-build && \
       g++ add.cpp -o add && \
       g++ mul.cpp -o mul
CMD ["./add"]