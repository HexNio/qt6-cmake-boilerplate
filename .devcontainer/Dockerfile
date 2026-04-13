FROM ubuntu:25.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends \
    build-essential \
    cmake \
    ninja-build \
    git \
    clang \
    clangd \
    clang-tidy \
    clang-format \
    lcov \
    libgtest-dev \
    qt6-base-dev \
    qt6-base-doc \
    qt6-base-private-dev \
    qt6-websockets-dev \
    qt6-websockets-doc \
    pkg-config \
    ca-certificates \
    sudo \
    wget \
    python3 \
    python3-pip

USER ubuntu

RUN mkdir /tmp/dep \
    && cd /tmp/dep \
    && git clone https://github.com/qt/qtmqtt.git \
    && cd qtmqtt \
    && git checkout 6.8.3 \
    && mkdir build \
    && cd build \ 
    && cmake .. -DCMAKE_BUILD_TYPE=Release -G Ninja \
    && ninja -j8

USER root
RUN cd /tmp/dep/qtmqtt/build && ninja install
RUN sudo usermod -aG sudo ubuntu

USER ubuntu

RUN pip install gcovr --break-system-packages
