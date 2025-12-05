#!/bin/bash

# Script gỡ toàn bộ cấu hình môi trường xdp-tutorial
# Chạy: chmod +x uninstall.sh && ./uninstall.sh

echo "=== Bắt đầu gỡ cài đặt môi trường XDP ==="
echo ""
echo "CẢNH BÁO: Script này sẽ gỡ các thư viện sau:"
echo "  - clang, llvm"
echo "  - libbpf-dev, libxdp-dev, xdp-tools"
echo "  - libelf-dev, zlib1g-dev, libpcap-dev"
echo "  - libc6-dev-i386"
echo ""
read -p "Bạn có chắc chắn muốn tiếp tục? (y/n): " confirm

if [ "$confirm" != "y" ]; then
    echo "Đã hủy."
    exit 0
fi

echo ""
echo "[1/4] Gỡ thư viện eBPF/XDP..."
sudo apt remove -y \
    libbpf-dev \
    libxdp-dev \
    xdp-tools

echo "[2/4] Gỡ thư viện phụ thuộc..."
sudo apt remove -y \
    libelf-dev \
    libpcap-dev \
    libc6-dev-i386

echo "[3/4] Gỡ công cụ compiler..."
sudo apt remove -y \
    clang \
    llvm

echo "[4/4] Dọn dẹp package không dùng..."
sudo apt autoremove -y

# Xóa file config.mk nếu có
if [ -f "config.mk" ]; then
    rm -f config.mk
    echo "Đã xóa file config.mk"
fi

echo ""
echo "=== Gỡ cài đặt hoàn tất ==="
echo ""
echo "Lưu ý: gcc, make, git, pkg-config, zlib1g-dev, linux-headers"
echo "       không bị gỡ vì có thể ảnh hưởng hệ thống."
echo ""
