#!/bin/bash
# 빌드 결과 리포트 생성 스크립트

SYSTEM_INFO_FILE=$1
RESULT_FILE=$2
DEP_TIME=$3
APK_TIME=$4
BUNDLE_TIME=$5

if [ -z "$SYSTEM_INFO_FILE" ] || [ -z "$RESULT_FILE" ]; then
    echo "사용법: $0 <system_info_file> <result_file> <dep_time> <apk_time> <bundle_time>"
    exit 1
fi

# 타임스탬프 추출
TIMESTAMP=$(basename "$RESULT_FILE" | sed 's/build_result_//' | sed 's/.txt//')
REPORT_FILE="build_results/report_${TIMESTAMP}.md"

# 총 빌드 시간 계산
TOTAL_TIME=$((DEP_TIME + APK_TIME + BUNDLE_TIME))
TOTAL_MIN=$(echo "scale=2; $TOTAL_TIME/60" | bc)

# 시스템 정보 추출
OS_INFO=$(grep "운영체제:" "$SYSTEM_INFO_FILE" | head -1)
CPU_INFO=$(grep "CPU:" "$SYSTEM_INFO_FILE" | head -1)
CORE_INFO=$(grep "코어 수:" "$SYSTEM_INFO_FILE" | head -1)
MEMORY_INFO=$(grep "메모리:" "$SYSTEM_INFO_FILE" | head -1)
FLUTTER_VERSION=$(grep "Flutter 버전:" "$SYSTEM_INFO_FILE" | head -1)

# 마크다운 리포트 생성
cat > "$REPORT_FILE" << EOF
# Flutter 빌드 속도 측정 리포트

## 측정 정보
- **측정 일시**: $(date -r $(stat -f%m "$RESULT_FILE") +"%Y-%m-%d %H:%M:%S" 2>/dev/null || date -r "$RESULT_FILE" +"%Y-%m-%d %H:%M:%S" 2>/dev/null || date +"%Y-%m-%d %H:%M:%S")
- **리포트 ID**: $TIMESTAMP

---

## 시스템 사양

$OS_INFO
$CPU_INFO
$CORE_INFO
$MEMORY_INFO

### 개발 환경
$FLUTTER_VERSION

---

## 빌드 결과

### 소요 시간 요약

| 항목 | 시간 (초) | 시간 (분) | 비율 |
|------|-----------|-----------|------|
| 의존성 설치 | ${DEP_TIME}초 | $(echo "scale=2; $DEP_TIME/60" | bc)분 | $(echo "scale=1; $DEP_TIME*100/$TOTAL_TIME" | bc)% |
| APK 빌드 | ${APK_TIME}초 | $(echo "scale=2; $APK_TIME/60" | bc)분 | $(echo "scale=1; $APK_TIME*100/$TOTAL_TIME" | bc)% |
| App Bundle 빌드 | ${BUNDLE_TIME}초 | $(echo "scale=2; $BUNDLE_TIME/60" | bc)분 | $(echo "scale=1; $BUNDLE_TIME*100/$TOTAL_TIME" | bc)% |
| **총 소요 시간** | **${TOTAL_TIME}초** | **${TOTAL_MIN}분** | **100%** |

### 성능 지표

- **빌드 속도**: $(echo "scale=2; 60/$APK_TIME" | bc) 빌드/시간 (APK 기준)
- **시간당 처리량**: $(echo "scale=2; 3600/$TOTAL_TIME" | bc) 전체 빌드/시간

---

## 상세 정보

전체 빌드 로그는 다음 파일을 참조하세요:
- 빌드 로그: \`$(basename "$RESULT_FILE")\`
- 시스템 정보: \`$(basename "$SYSTEM_INFO_FILE")\`

---

## 비교 데이터

다른 PC와 비교하려면 이 리포트를 공유하세요.

### 간단 비교표 (수동 입력용)

| PC 이름 | CPU | 메모리 | APK 빌드 시간 | 총 시간 |
|---------|-----|--------|---------------|---------|
| 현재 PC | - | - | ${APK_TIME}초 | ${TOTAL_TIME}초 |
| PC 2 | - | - | - | - |
| PC 3 | - | - | - | - |

---

*이 리포트는 자동으로 생성되었습니다.*
EOF

echo -e "\033[0;32m✓ 리포트 생성 완료: $REPORT_FILE\033[0m"
