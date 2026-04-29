Docker container to allow running cygwin datcom.

usage after building:

    docker run --rm -it -v $(pwd):/workdir datcom

will run the executable in the current directory.

Do mind, cygwin version seems to be picky with continued inputs for arrays.
This may be a wine problem.

Continued lines for arrays may not contain more than 4 values.
If you have more than 4 values, put them into the following line.

eg.

```
  MACH(1)=0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0,
  1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9, 2.0, 
```
becomes

```
  MACH(1)=0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0,
  1.1, 1.2, 1.3, 1.4,
  1.5, 1.6, 1.7, 1.8,
  1.9, 2.0, 
```

All inputs must end with a comma, even at the end of the namelist.