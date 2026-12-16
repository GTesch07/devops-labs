#!/usr/bin/env bash
set -e
export DEBIAN_FRONTEND=noninteractive

apt-get update -y
apt-get install -y curl git vim htop

echo "ubuntu-teste pronto: $(hostname) / $(lsb_release -ds 2>/dev/null || cat /etc/os-release | head -1)"
