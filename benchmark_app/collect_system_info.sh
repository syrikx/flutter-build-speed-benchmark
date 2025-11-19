#!/bin/bash
# 시스템 정보 수집 스크립트

echo "========================================="
echo "  시스템 정보"
echo "========================================="
echo ""
echo "측정 시간: $(date +"%Y-%m-%d %H:%M:%S")"
echo ""

# OS 정보
echo "--- OS 정보 ---"
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "운영체제: macOS"
    echo "버전: $(sw_vers -productVersion)"
    echo "빌드: $(sw_vers -buildVersion)"

    # Mac 모델 정보
    echo ""
    echo "--- 하드웨어 정보 ---"
    echo "모델: $(sysctl -n hw.model)"

    # CPU 정보
    echo "CPU: $(sysctl -n machdep.cpu.brand_string)"
    echo "코어 수: $(sysctl -n hw.physicalcpu) (물리) / $(sysctl -n hw.logicalcpu) (논리)"

    # 메모리 정보
    MEMORY_GB=$(echo "scale=2; $(sysctl -n hw.memsize) / 1024 / 1024 / 1024" | bc)
    echo "메모리: ${MEMORY_GB} GB"

    # 디스크 정보
    echo ""
    echo "--- 디스크 정보 ---"
    df -h / | tail -1 | awk '{print "디스크 사용: " $3 " / " $2 " (" $5 " 사용 중)"}'

elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo "운영체제: Linux"
    echo "배포판: $(lsb_release -d | cut -f2-)"
    echo "커널: $(uname -r)"

    echo ""
    echo "--- 하드웨어 정보 ---"

    # CPU 정보
    echo "CPU: $(lscpu | grep 'Model name' | cut -f 2 -d ":" | awk '{$1=$1}1')"
    echo "코어 수: $(nproc)"

    # 메모리 정보
    MEMORY_GB=$(free -g | awk '/^Mem:/{print $2}')
    echo "메모리: ${MEMORY_GB} GB"

    # 디스크 정보
    echo ""
    echo "--- 디스크 정보 ---"
    df -h / | tail -1 | awk '{print "디스크 사용: " $3 " / " $2 " (" $5 " 사용 중)"}'

elif [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" ]]; then
    echo "운영체제: Windows"
    echo "버전: $(cmd.exe /c ver)"

    echo ""
    echo "--- 하드웨어 정보 ---"
    echo "CPU: $(wmic cpu get name | tail -2 | head -1)"
    echo "코어 수: $(wmic cpu get NumberOfCores | tail -2 | head -1)"

    MEMORY_GB=$(wmic computersystem get TotalPhysicalMemory | tail -2 | head -1 | awk '{printf "%.2f", $1/1024/1024/1024}')
    echo "메모리: ${MEMORY_GB} GB"
fi

# Flutter 정보
echo ""
echo "--- Flutter 정보 ---"
echo "Flutter 버전: $(flutter --version | head -1)"
echo "Dart 버전: $(dart --version 2>&1 | head -1)"

# Flutter Doctor 요약
echo ""
echo "--- Flutter Doctor ---"
flutter doctor -v

echo ""
echo "========================================="
