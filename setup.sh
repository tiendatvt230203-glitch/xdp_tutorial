#!/bin/bash

# Script tự động cài đặt môi trường cho xdp-tutorial
# Chạy: chmod +x setup.sh && ./setup.sh

set -e

echo "=== Bắt đầu cài đặt môi trường XDP ==="

# Cập nhật apt
echo "[1/7] Cập nhật apt..."
sudo apt update

# Cài đặt các công cụ cơ bản
echo "[2/7] Cài đặt công cụ cơ bản..."
sudo apt install -y \
    clang \
    llvm \
    gcc \
    make \
    pkg-config \
    git

# Cài đặt thư viện eBPF/XDP
echo "[3/7] Cài đặt thư viện eBPF/XDP..."
sudo apt install -y \
    libbpf-dev \
    libxdp-dev \
    xdp-tools \
    linux-headers-$(uname -r)

# Cài đặt thư viện phụ thuộc khác
echo "[4/7] Cài đặt thư viện phụ thuộc..."
sudo apt install -y \
    libelf-dev \
    zlib1g-dev \
    libpcap-dev

# Cài đặt thư viện 32-bit (fix lỗi gnu/stubs-32.h)
echo "[5/7] Cài đặt thư viện 32-bit..."
sudo apt install -y libc6-dev-i386

# Clone submodules nếu cần
echo "[6/7] Cập nhật git submodules..."
git submodule update --init --recursive

# Chạy configure
echo "[7/7] Chạy configure..."
if [ -f "configure" ]; then
    ./configure
fi

echo ""
echo "=== Cài đặt hoàn tất ==="
echo ""
echo "Cách sử dụng:"
echo "  cd basic01-xdp-pass/"
echo "  make"
echo ""
