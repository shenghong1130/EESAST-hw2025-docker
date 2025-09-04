#!/bin/bash
docker build -t hw_copy -f hw_copy/Dockerfile .
docker run --rm hw_copy ./add 11 23
docker run --rm hw_copy ./mul 11 23