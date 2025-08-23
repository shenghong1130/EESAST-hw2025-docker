
docker build -t cpp-calculator -f C:\Users\36467\EESAST-hw2025-docker\hw_copy\Dockerfile C:\Users\36467\EESAST-hw2025-docker
docker run --rm cpp-calculator /app/add 5 3
docker run --rm cpp-calculator /app/mul 5 3