FROM dockerproxy.net/library/ubuntu:latest
RUN apt-get update && apt-get install -y g++ && rm -rf /var/lib/apt/lists/*
COPY src/ /app/src
WORKDIR /app/src
RUN g++ -o add add.cpp && g++ -o mul mul.cpp
ENTRYPOINT ["./add"]