FROM ubuntu:22.04

MAINTAINER RealTek-Fusion-OS Development Team

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    git \
    make \
    python3 \
    python3-pip \
    pkg-config \
    libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Install Rust
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
ENV PATH="/root/.cargo/bin:${PATH}"

# Add x86_64 bare metal target
RUN rustup target add x86_64-unknown-none

# Install Python dependencies
RUN pip3 install --no-cache-dir pylint 2>/dev/null || true

# Set working directory
WORKDIR /realtek-fusion-os

# Copy project files
COPY . .

# Build the OS
RUN make clean && make build

# Expose port for potential services
EXPOSE 8000

# Default command
CMD ["/bin/bash"]

# Build instructions:
# docker build -t realtek-fusion-os .
# docker run -it realtek-fusion-os
# docker run -it realtek-fusion-os ./boot.sh
