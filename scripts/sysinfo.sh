#!/usr/bin/env bash
# sysinfo.sh — Print basic system information
# Usage: ./scripts/sysinfo.sh

set -euo pipefail

echo "========================================"
echo "       System Information Report        "
echo "========================================"
echo ""

echo ">> Current User:"
whoami
echo ""

echo ">> Current Date & Time:"
date
echo ""

echo ">> Disk Usage:"
df -h
echo ""

echo "========================================"
echo "       End of Report                    "
echo "========================================"
