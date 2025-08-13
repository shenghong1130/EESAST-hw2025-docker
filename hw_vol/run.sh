# Add your commands here
# docker build -t test2 -f Dockerfile .. #
docker run -v /mnt/d/project/git/NormalAll/docker_try/EESAST-hw2025-docker/src:/app/src test2 #
bash -c "g++ ./src/add.cpp -o ./output/add && ./output/add 5 3" #