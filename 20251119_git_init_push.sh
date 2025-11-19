#!/bin/bash
# Git 저장소 초기화 및 GitHub 업로드 스크립트

set -e

echo "========================================="
echo "  Flutter 빌드 속도 측정 - GitHub 업로드"
echo "========================================="
echo ""

cd /Users/wykim/flutter_build_speed

# Git 저장소 초기화
if [ ! -d ".git" ]; then
    echo "[1/5] Git 저장소 초기화 중..."
    git init
    echo "✓ Git 저장소 초기화 완료"
else
    echo "[1/5] Git 저장소가 이미 존재합니다"
fi

echo ""

# 파일 추가
echo "[2/5] 파일 추가 중..."
git add .
echo "✓ 파일 추가 완료"

echo ""

# 상태 확인
echo "[3/5] Git 상태 확인..."
git status

echo ""

# 커밋
echo "[4/5] 커밋 생성 중..."
git commit -m "Flutter 빌드 속도 측정 프로젝트 초기 커밋

- Flutter 빌드 속도 자동 측정 도구
- APK, App Bundle 빌드 시간 측정
- 시스템 정보 자동 수집
- 마크다운 리포트 자동 생성
- 크로스 플랫폼 지원 (macOS, Linux, Windows)

🤖 Generated with [Claude Code](https://claude.com/claude-code)

Co-Authored-By: Claude <noreply@anthropic.com>"

echo "✓ 커밋 생성 완료"

echo ""
echo "========================================="
echo "  다음 단계: GitHub 원격 저장소 연결"
echo "========================================="
echo ""
echo "1. GitHub에서 새 저장소를 생성하세요:"
echo "   https://github.com/new"
echo ""
echo "2. 저장소 이름 예시: flutter-build-speed-benchmark"
echo ""
echo "3. 원격 저장소를 추가하고 푸시하세요:"
echo ""
echo "   git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "또는 SSH를 사용하는 경우:"
echo ""
echo "   git remote add origin git@github.com:YOUR_USERNAME/REPO_NAME.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "========================================="
echo ""
echo "현재 브랜치:"
git branch

echo ""
echo "준비 완료! 위 명령어를 실행하여 GitHub에 업로드하세요."
