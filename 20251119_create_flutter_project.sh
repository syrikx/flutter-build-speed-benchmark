#!/bin/bash
# Flutter 빌드 속도 측정용 프로젝트 생성

echo "=== Flutter 빌드 속도 측정 프로젝트 생성 ==="

# Flutter 프로젝트 생성
echo "Flutter 프로젝트 생성 중..."
flutter create benchmark_app

echo "프로젝트 생성 완료!"
echo "디렉토리: $(pwd)/benchmark_app"
