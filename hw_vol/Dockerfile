FROM ubuntu:20.04
RUN apt-get update && apt-get install -y g++
WORKDIR /app
CMD ["bash", "-c", "g++ /host_src/$1 -o /host_src/$2 && /host_src/$2 $3"]