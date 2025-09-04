#!/bin/bash
docker build -t hw_copy .
docker run --rm hw_copy "$1"