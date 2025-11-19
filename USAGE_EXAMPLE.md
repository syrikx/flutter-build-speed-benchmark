# Flutter 빌드 속도 측정 - 사용 예제

## 📁 파일 구조

```
flutter_build_speed/
├── benchmark_app/                          # 측정용 Flutter 프로젝트
│   ├── measure_build.sh                    # 메인 측정 스크립트
│   ├── collect_system_info.sh              # 시스템 정보 수집
│   ├── generate_report.sh                  # 리포트 생성
│   ├── lib/                                # Flutter 앱 소스
│   ├── android/                            # Android 빌드 설정
│   └── build_results/                      # 측정 결과 (실행 후 생성)
│       ├── build_result_[timestamp].txt
│       ├── system_info_[timestamp].txt
│       └── report_[timestamp].md
├── flutter_build_benchmark.tar.gz          # 배포용 압축 파일 (Linux/macOS)
├── flutter_build_benchmark.zip             # 배포용 압축 파일 (Windows)
├── QUICK_START.md                          # 빠른 시작 가이드
└── USAGE_EXAMPLE.md                        # 이 파일
```

## 🎬 실행 예제

### 시나리오: 3대의 PC에서 빌드 속도 비교

#### PC 1: MacBook Pro M1 (개발자 노트북)

```bash
# 1. 압축 해제
tar -xzf flutter_build_benchmark.tar.gz
cd benchmark_app

# 2. 권한 부여
chmod +x *.sh

# 3. 측정 실행
./measure_build.sh
```

**예상 출력:**
```
========================================
  Flutter 빌드 속도 측정 시작
========================================

[1/5] 시스템 정보 수집 중...
✓ 시스템 정보 저장 완료

[2/5] Flutter 클린 실행 중...
✓ 클린 완료

[3/5] 의존성 설치 중...
✓ 의존성 설치 완료 (15초)

[4/5] APK 빌드 중 (Release)...
✓ APK 빌드 완료 (45초)

[5/5] App Bundle 빌드 중 (Release)...
✓ App Bundle 빌드 완료 (38초)

========================================
  빌드 결과 요약
========================================

의존성 설치:        15초
APK 빌드:          45초
App Bundle 빌드:   38초
총 소요 시간:      98초 (1.63분)

결과 파일: build_results/build_result_20251119_143052.txt
시스템 정보: build_results/system_info_20251119_143052.txt

리포트 생성 중...
✓ 리포트 생성 완료: build_results/report_20251119_143052.md

========================================
✓ 모든 측정 완료!
========================================
```

#### PC 2: Windows Desktop (게임용 고성능 PC)

```bash
# Git Bash 또는 WSL에서 실행
unzip flutter_build_benchmark.zip
cd benchmark_app
bash measure_build.sh
```

**예상 결과:**
- 의존성 설치: 18초
- APK 빌드: 38초
- App Bundle 빌드: 32초
- 총 소요 시간: 88초

#### PC 3: Linux Workstation (서버급 워크스테이션)

```bash
tar -xzf flutter_build_benchmark.tar.gz
cd benchmark_app
chmod +x *.sh
./measure_build.sh
```

**예상 결과:**
- 의존성 설치: 12초
- APK 빌드: 32초
- App Bundle 빌드: 28초
- 총 소요 시간: 72초

## 📊 결과 비교

각 PC의 `build_results/report_*.md` 파일을 수집하여 비교:

### 비교표

| PC | OS | CPU | 메모리 | 의존성 | APK 빌드 | Bundle | 총 시간 | 순위 |
|----|----|-----|--------|--------|----------|--------|---------|------|
| MacBook Pro M1 | macOS | Apple M1 | 16GB | 15초 | 45초 | 38초 | **98초** | 2위 |
| Windows Desktop | Windows 11 | i7-10700K | 32GB | 18초 | 38초 | 32초 | **88초** | 3위 |
| Linux Workstation | Ubuntu 22.04 | Ryzen 9 5950X | 64GB | 12초 | 32초 | 28초 | **72초** | 🏆 1위 |

### 분석

1. **가장 빠른 PC**: Linux Workstation (72초)
   - 고성능 CPU (Ryzen 9 5950X)
   - 대용량 메모리 (64GB)
   - 최적화된 Linux 환경

2. **중간 성능**: Windows Desktop (88초)
   - 고성능 CPU이지만 M1보다 빌드 속도 빠름
   - Windows 환경에서의 오버헤드

3. **MacBook Pro M1**: 98초
   - Apple Silicon의 효율성에도 불구하고 빌드 시간은 상대적으로 김
   - Rosetta 2 호환성 이슈 가능성

## 📈 실제 사용 사례

### 사례 1: 개발 환경 업그레이드 의사결정

회사에서 개발자들의 PC 업그레이드 예산이 생겼을 때:

1. 후보 PC들을 각각 테스트
2. 빌드 속도 측정 결과로 ROI 분석
3. 가성비 최고의 구성 선택

### 사례 2: CI/CD 서버 선택

클라우드 인스턴스 타입 선택 시:

1. 여러 인스턴스 타입에서 측정
2. 비용 대비 빌드 속도 비교
3. 최적 인스턴스 타입 결정

### 사례 3: 팀 내 빌드 환경 표준화

1. 팀원들의 로컬 환경에서 각각 측정
2. 빌드 속도 차이가 큰 환경 파악
3. 최적화 가이드 작성

## 🔧 고급 사용법

### 반복 측정 (3회 평균)

```bash
#!/bin/bash
# 3번 측정하여 평균 계산

for i in {1..3}; do
    echo "=== 측정 $i/3 ==="
    ./measure_build.sh
    sleep 60  # 1분 대기 (시스템 안정화)
done

# 결과 분석은 build_results/ 디렉토리에서 수동으로 확인
```

### 특정 빌드만 측정

APK만 빌드하고 싶다면 `measure_build.sh`를 수정:

```bash
# measure_build.sh에서 App Bundle 빌드 부분 주석 처리
# 또는 직접 명령어 실행
flutter clean
flutter pub get
time flutter build apk --release
```

### 결과 자동 수집

```bash
#!/bin/bash
# collect_all_reports.sh

PC_NAME="MacBookPro_M1"
mkdir -p ~/build_reports/$PC_NAME
cp build_results/report_*.md ~/build_reports/$PC_NAME/
echo "리포트가 ~/build_reports/$PC_NAME/ 에 저장되었습니다"
```

## 💡 팁

1. **첫 실행은 버리세요**: Gradle 다운로드 등으로 정확하지 않을 수 있습니다
2. **동일한 네트워크 환경**: 의존성 다운로드 속도 차이를 최소화
3. **백그라운드 앱 종료**: CPU/메모리 리소스 확보
4. **여러 번 측정**: 평균값을 사용하면 더 정확합니다
5. **SSD 상태 확인**: 디스크 I/O가 빌드 속도에 큰 영향을 줍니다

## 🎯 다음 단계

1. 각 PC에서 측정 완료
2. `build_results/report_*.md` 파일 수집
3. 스프레드시트나 문서로 정리
4. 성능 분석 및 개선 계획 수립

---

궁금한 점이 있으면 `README.md`를 참조하거나 이슈를 등록해주세요!
