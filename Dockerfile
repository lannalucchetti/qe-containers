FROM ubuntu:24.04

RUN apt-get update
RUN apt-get install -y --no-install-recommends \
        ca-certificates git pkg-config \
        build-essential gfortran cmake ninja-build \
        openmpi-bin libopenmpi-dev \
        libopenblas-openmp-dev libblas-dev liblapack-dev \
        libscalapack-openmpi-dev \
        libfftw3-dev libfftw3-mpi-dev \
        libxc-dev \
        libgomp1 libgfortran5 wget

RUN wget https://gitlab.com/QEF/q-e/-/archive/qe-7.6/q-e-qe-7.6.tar.gz
RUN tar -zxvf q-e-qe-7.6.tar.gz
RUN cd q-e-qe-7.6 && ./configure && make all

RUN ldconfig
RUN apt-get clean

ENTRYPOINT ["/bin/bash"]