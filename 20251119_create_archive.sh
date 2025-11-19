#!/bin/bash
# 빌드 속도 측정 프로젝트 압축 파일 생성

cd /Users/wykim/flutter_build_speed

echo "=== Flutter 빌드 속도 측정 프로젝트 압축 ==="
echo ""

# .gitignore에 있는 파일들 제외하고 압축
# build, .dart_tool 등 불필요한 파일 제외

# tar.gz 압축 (Linux/macOS 호환)
echo "[1/2] tar.gz 압축 파일 생성 중..."
tar -czf flutter_build_benchmark.tar.gz \
  --exclude='benchmark_app/.dart_tool' \
  --exclude='benchmark_app/build' \
  --exclude='benchmark_app/.idea' \
  --exclude='benchmark_app/build_results' \
  --exclude='benchmark_app/ios/Pods' \
  --exclude='benchmark_app/ios/.symlinks' \
  --exclude='benchmark_app/android/.gradle' \
  --exclude='benchmark_app/android/app/build' \
  benchmark_app/

echo "✓ flutter_build_benchmark.tar.gz 생성 완료"

# zip 압축 (Windows 호환)
echo "[2/2] zip 압축 파일 생성 중..."
zip -r flutter_build_benchmark.zip benchmark_app/ \
  -x "benchmark_app/.dart_tool/*" \
  -x "benchmark_app/build/*" \
  -x "benchmark_app/.idea/*" \
  -x "benchmark_app/build_results/*" \
  -x "benchmark_app/ios/Pods/*" \
  -x "benchmark_app/ios/.symlinks/*" \
  -x "benchmark_app/android/.gradle/*" \
  -x "benchmark_app/android/app/build/*" \
  > /dev/null

echo "✓ flutter_build_benchmark.zip 생성 완료"

echo ""
echo "=== 압축 완료 ==="
echo ""
ls -lh flutter_build_benchmark.*
echo ""
echo "다른 PC로 복사하여 사용하세요:"
echo "  tar -xzf flutter_build_benchmark.tar.gz"
echo "  또는"
echo "  unzip flutter_build_benchmark.zip"
