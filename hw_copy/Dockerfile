FROM ubuntu:22.04
RUN apt-get update \
&& apt-get install -y g++
COPY /src/add.cpp /test/
COPY /src/mul.cpp /test/
WORKDIR /test
RUN g++ add.cpp -o add \
&& g++ mul.cpp -o mul 
# Add your commands here