FROM ubuntu:26.04

ENV DEBIAN_FRONTEND=noninteractive
ENV QT_QPA_PLATFORM=offscreen
ENV LANG=C.UTF-8

WORKDIR /workspace

COPY install-dependencies.sh build.sh verify.sh ./

RUN apt-get update && apt-get install -y sudo
RUN ./install-dependencies.sh
RUN ./build.sh
RUN ./verify.sh

CMD ["/bin/bash"]
