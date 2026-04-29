Docker container to allow running cygwin datcom.

usage after building:

    docker run --rm -it -v $(pwd):/workdir datcom

will run the executable in the current directory.