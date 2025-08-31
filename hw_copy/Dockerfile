FROM ubuntu:20.04
RUN apt-get update && apt-get install -y g++
COPY src/ /app/src
WORKDIR /app
RUN g++ /app/src/add.cpp -o add && g++ /app/src/mul.cpp -o mul
CMD ["./program1"]