#!/bin/bash
docker run --rm -v "$(pwd)/../src:/workspace" hw_vol bash -c "
  cd /workspace &&
  g++ -o output '$1' &&
  shift &&
  ./output \"\$@\"
" -- "$@"