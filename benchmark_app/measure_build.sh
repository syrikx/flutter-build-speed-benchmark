#!/bin/bash
# Flutter 빌드 속도 측정 스크립트

set -e

# 색상 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 결과 디렉토리 생성
RESULT_DIR="build_results"
mkdir -p "$RESULT_DIR"

# 타임스탬프 생성
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
RESULT_FILE="$RESULT_DIR/build_result_${TIMESTAMP}.txt"

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  Flutter 빌드 속도 측정 시작${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# 시스템 정보 수집
echo -e "${YELLOW}[1/5] 시스템 정보 수집 중...${NC}"
./collect_system_info.sh > "$RESULT_DIR/system_info_${TIMESTAMP}.txt"
echo -e "${GREEN}✓ 시스템 정보 저장 완료${NC}"
echo ""

# Flutter 클린
echo -e "${YELLOW}[2/5] Flutter 클린 실행 중...${NC}"
flutter clean > /dev/null 2>&1
echo -e "${GREEN}✓ 클린 완료${NC}"
echo ""

# 의존성 설치
echo -e "${YELLOW}[3/5] 의존성 설치 중...${NC}"
echo "시작 시간: $(date +"%Y-%m-%d %H:%M:%S")" >> "$RESULT_FILE"
echo "" >> "$RESULT_FILE"

DEP_START=$(date +%s)
flutter pub get >> "$RESULT_FILE" 2>&1
DEP_END=$(date +%s)
DEP_TIME=$((DEP_END - DEP_START))

echo -e "${GREEN}✓ 의존성 설치 완료 (${DEP_TIME}초)${NC}"
echo "의존성 설치 시간: ${DEP_TIME}초" >> "$RESULT_FILE"
echo "" >> "$RESULT_FILE"

# APK 빌드 (Release)
echo -e "${YELLOW}[4/5] APK 빌드 중 (Release)...${NC}"
echo "--- APK 빌드 시작 ---" >> "$RESULT_FILE"

APK_START=$(date +%s)
flutter build apk --release >> "$RESULT_FILE" 2>&1
APK_END=$(date +%s)
APK_TIME=$((APK_END - APK_START))

echo -e "${GREEN}✓ APK 빌드 완료 (${APK_TIME}초)${NC}"
echo "" >> "$RESULT_FILE"
echo "APK 빌드 시간: ${APK_TIME}초" >> "$RESULT_FILE"
echo "" >> "$RESULT_FILE"

# App Bundle 빌드 (Release)
echo -e "${YELLOW}[5/5] App Bundle 빌드 중 (Release)...${NC}"
echo "--- App Bundle 빌드 시작 ---" >> "$RESULT_FILE"

BUNDLE_START=$(date +%s)
flutter build appbundle --release >> "$RESULT_FILE" 2>&1
BUNDLE_END=$(date +%s)
BUNDLE_TIME=$((BUNDLE_END - BUNDLE_START))

echo -e "${GREEN}✓ App Bundle 빌드 완료 (${BUNDLE_TIME}초)${NC}"
echo "" >> "$RESULT_FILE"
echo "App Bundle 빌드 시간: ${BUNDLE_TIME}초" >> "$RESULT_FILE"
echo "" >> "$RESULT_FILE"

# 총 빌드 시간 계산
TOTAL_TIME=$((DEP_TIME + APK_TIME + BUNDLE_TIME))

# 결과 요약
echo "" | tee -a "$RESULT_FILE"
echo -e "${BLUE}========================================${NC}" | tee -a "$RESULT_FILE"
echo -e "${BLUE}  빌드 결과 요약${NC}" | tee -a "$RESULT_FILE"
echo -e "${BLUE}========================================${NC}" | tee -a "$RESULT_FILE"
echo "" | tee -a "$RESULT_FILE"
echo "의존성 설치:        ${DEP_TIME}초" | tee -a "$RESULT_FILE"
echo "APK 빌드:          ${APK_TIME}초" | tee -a "$RESULT_FILE"
echo "App Bundle 빌드:   ${BUNDLE_TIME}초" | tee -a "$RESULT_FILE"
echo "총 소요 시간:      ${TOTAL_TIME}초 ($(echo "scale=2; $TOTAL_TIME/60" | bc)분)" | tee -a "$RESULT_FILE"
echo "" | tee -a "$RESULT_FILE"
echo "종료 시간: $(date +"%Y-%m-%d %H:%M:%S")" | tee -a "$RESULT_FILE"
echo "" | tee -a "$RESULT_FILE"
echo -e "${GREEN}결과 파일: $RESULT_FILE${NC}"
echo -e "${GREEN}시스템 정보: $RESULT_DIR/system_info_${TIMESTAMP}.txt${NC}"
echo ""

# 리포트 생성
echo -e "${YELLOW}리포트 생성 중...${NC}"
./generate_report.sh "$RESULT_DIR/system_info_${TIMESTAMP}.txt" "$RESULT_FILE" "$DEP_TIME" "$APK_TIME" "$BUNDLE_TIME"

echo -e "${BLUE}========================================${NC}"
echo -e "${GREEN}✓ 모든 측정 완료!${NC}"
echo -e "${BLUE}========================================${NC}"
