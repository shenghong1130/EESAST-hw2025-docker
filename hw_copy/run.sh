# Add your commands here
docker build -t hw_copy -f ./hw_copy/Dockerfile .
docker run --rm hw_copy ./add 3 5
docker run --rm hw_copy ./mul 3 5