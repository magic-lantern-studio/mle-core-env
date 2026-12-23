# Download base image Ubuntu 24.04
FROM ubuntu:24.04

# Do not ask questions while installing packages.
ENV DEBIAN_FRONTEND=noninteractive

# Install the build environment dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    cmake \
    curl \
    doxygen \
    freeglut3-dev \
    git \
    libboost-dev \
    libfreeimage-dev \
    libgif-dev \
    libglu1-mesa-dev \
    libjpeg-dev \
    libmotif-dev \
    libsndfile1-dev \
    libtiff-dev \
    libx11-dev \
    libxi-dev \
    libxmu-dev \
    libxpm-dev \
    libxt-dev \
    libzstd-dev \
    mesa-common-dev \
    pkg-config \
    python3-dev \
    tree && \
    rm -rf /var/lib/apt/lists/*

# Establish a build workspace location
ENV BUILD_ROOT=/magiclantern
WORKDIR $BUILD_ROOT
RUN mkdir -p $BUILD_ROOT/Projects/MagicLanternStudio \
             $BUILD_ROOT/Projects/Github-MagicLantern \
             $BUILD_ROOT/Downloads \
             $BUILD_ROOT/bin \
             /opt/MagicLantern

# Install Coin3D libraries (libCoin.so, libSoXt.so, libsimage.so)
RUN cd $BUILD_ROOT/Projects && \
    git clone --recurse-submodules --branch magiclantern https://github.com/magic-lantern-studio/coin coin && \
    cmake -S coin -B coin_build -G "Unix Makefiles" -DCMAKE_INSTALL_PREFIX=/usr/local -DCMAKE_BUILD_TYPE=Release -DCOIN_BUILD_DOCUMENTATION=OFF -DCOIN_BUILD_TESTS=OFF && \
    cmake --build coin_build --parallel $(nproc) && \
    cmake --install coin_build && \
    git clone --recurse-submodules --branch magiclantern https://github.com/magic-lantern-studio/soxt soxt && \
    cmake -S soxt -B soxt_build -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/usr/local -DCMAKE_PREFIX_PATH="/usr/local" -DSOXT_BUILD_DOCUMENTATION=OFF -DSOXT_BUILD_TESTS=OFF && \
    cmake --build soxt_build --parallel $(nproc) && \
    cmake --install soxt_build && \
    git clone --recurse-submodules --branch magiclantern https://github.com/magic-lantern-studio/simage simage && \
    cmake -S simage -B simage_build -G "Unix Makefiles" -DCMAKE_INSTALL_PREFIX=/usr/local -DCMAKE_BUILD_TYPE=Release -DSIMAGE_BUILD_DOCUMENTATION=OFF && \
    cmake --build simage_build --parallel $(nproc) && \
    cmake --install simage_build && \
    ldconfig && \
    cd $BUILD_ROOT/Projects && \
    rm -rf coin coin_build soxt soxt_build simage simage_build

# Define environment variables
ENV MLE_HOME=$BUILD_ROOT/Projects/MagicLanternStudio
ENV MLE_ROOT=/opt/MagicLantern
ENV MLE_WORKPRINTS=$BUILD_ROOT/Projects/MagicLanternStudio

# Build Magic Lantern SDK with CMake (Makefile.cmake), and the mtea title
# (Makefile.titles). The *_clobber targets remove the build directories again to
# keep the image small.
RUN cd $BUILD_ROOT/Projects/Github-MagicLantern && \
    git clone https://github.com/magic-lantern-studio/mle-core-env.git && \
    git clone https://github.com/magic-lantern-studio/mle-core-util.git && \
    git clone https://github.com/magic-lantern-studio/mle-core-math.git && \
    git clone https://github.com/magic-lantern-studio/mle-core-dwp.git && \
    git clone https://github.com/magic-lantern-studio/mle-core-dpp.git && \
    git clone https://github.com/magic-lantern-studio/mle-core-mlert.git && \
    git clone https://github.com/magic-lantern-studio/mle-parts.git && \
    git clone https://github.com/magic-lantern-studio/mle-players.git && \
    git clone https://github.com/magic-lantern-studio/mle-atk.git && \
    git clone https://github.com/magic-lantern-studio/mle-loaders.git && \
    git clone https://github.com/magic-lantern-studio/mle-studio.git && \
    git clone https://github.com/magic-lantern-studio/mle-titles.git && \
    ./mle-core-env/bin/scripts/stagemle.sh && \
    cd $MLE_HOME/build/linux && \
    make -f Makefile.cmake studio_install && \
    make -f Makefile.cmake studio_clobber && \
    make -f Makefile.titles mtea_install && \
    make -f Makefile.titles mtea_clobber

# Update PATH
ENV PATH=$MLE_ROOT/bin:$PATH

# Set LD_LIBRARY_PATH. The rehearsal, runtime and inventor libraries have the
# same names, so only the rehearsal ones are on the path; add lib/runtime or
# lib/inventor in front of it to use those instead.
ENV LD_LIBRARY_PATH=$MLE_ROOT/lib:$MLE_ROOT/lib/rehearsal:/usr/local/lib
