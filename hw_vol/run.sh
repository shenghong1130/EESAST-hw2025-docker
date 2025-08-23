docker build -t cpp-vol-compiler .
docker run --rm -v "C:\Users\36467\EESAST-hw2025-docker\src:/app" cpp-vol-compiler sh -c "g++ -o /app/add /app/add.cpp && /app/add 5 3"
docker run --rm -v "C:\Users\36467\EESAST-hw2025-docker\src:/app" cpp-vol-compiler sh -c "g++ -o /app/mul /app/mul.cpp && /app/mul 5 3"