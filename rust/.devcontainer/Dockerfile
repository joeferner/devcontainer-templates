FROM mcr.microsoft.com/devcontainers/rust:2.0.8-bookworm

RUN apt-get update

# install perf and flamegraph
RUN \
  apt-get install -y linux-perf \
  && cargo install flamegraph \
  && rm -rf /usr/local/cargo/registry
