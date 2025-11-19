#!/bin/bash
# 스크립트 파일 실행 권한 설정

cd /Users/wykim/flutter_build_speed/benchmark_app

echo "=== 스크립트 실행 권한 부여 ==="

chmod +x measure_build.sh
chmod +x collect_system_info.sh
chmod +x generate_report.sh

echo "✓ measure_build.sh 실행 권한 부여"
echo "✓ collect_system_info.sh 실행 권한 부여"
echo "✓ generate_report.sh 실행 권한 부여"

echo ""
echo "모든 스크립트 준비 완료!"
echo ""
echo "사용법:"
echo "  cd /Users/wykim/flutter_build_speed/benchmark_app"
echo "  ./measure_build.sh"
