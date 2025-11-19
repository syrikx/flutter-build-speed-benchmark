# Flutter 빌드 속도 측정 프로젝트

여러 PC 환경에서 동일한 Flutter 프로젝트의 빌드 속도를 자동으로 측정하고 비교하는 도구입니다.

## 🎯 프로젝트 목적

- 다양한 하드웨어 환경에서 Flutter 빌드 성능 비교
- 개발 환경 업그레이드 의사결정을 위한 객관적 데이터 제공
- CI/CD 서버 선택 시 성능 벤치마크

## 📦 구성 파일

```
flutter_build_speed/
├── benchmark_app/                          # 측정용 Flutter 프로젝트
│   ├── measure_build.sh                    # 🚀 메인 측정 스크립트
│   ├── collect_system_info.sh              # 시스템 정보 수집
│   ├── generate_report.sh                  # 리포트 생성
│   └── build_results/                      # 측정 결과 (자동 생성)
├── flutter_build_benchmark.tar.gz          # 배포용 (Linux/macOS)
├── flutter_build_benchmark.zip             # 배포용 (Windows)
├── QUICK_START.md                          # 빠른 시작 가이드
├── USAGE_EXAMPLE.md                        # 사용 예제
└── README.md                               # 이 파일
```

## ⚡ 빠른 시작

### 1. 압축 해제

**Linux/macOS:**
```bash
tar -xzf flutter_build_benchmark.tar.gz
cd benchmark_app
```

**Windows:**
```bash
unzip flutter_build_benchmark.zip
cd benchmark_app
```

### 2. 실행

**Linux/macOS:**
```bash
chmod +x *.sh
./measure_build.sh
```

**Windows (Git Bash/WSL):**
```bash
bash measure_build.sh
```

### 3. 결과 확인

`build_results/report_[timestamp].md` 파일을 열어 결과를 확인하세요!

## 📊 측정 항목

| 항목 | 설명 | 명령어 |
|------|------|--------|
| 의존성 설치 | Flutter 패키지 다운로드 및 설치 | `flutter pub get` |
| APK 빌드 | Release 모드 APK 생성 | `flutter build apk --release` |
| App Bundle | Release 모드 AAB 생성 | `flutter build appbundle --release` |
| 시스템 정보 | CPU, 메모리, OS 정보 수집 | `sysctl`, `lscpu` 등 |

## 📁 결과 파일

측정 후 `build_results/` 디렉토리에 생성되는 파일들:

- **report_[timestamp].md** - 읽기 쉬운 마크다운 리포트 (권장)
- **build_result_[timestamp].txt** - 상세 빌드 로그
- **system_info_[timestamp].txt** - 시스템 하드웨어 정보

## 🖥️ 다른 PC로 배포

### 방법 1: USB/파일 전송

1. `flutter_build_benchmark.tar.gz` 또는 `.zip` 파일을 복사
2. 다른 PC에서 압축 해제 후 실행

### 방법 2: Git 저장소

```bash
cd benchmark_app
git init
git add .
git commit -m "Flutter 빌드 속도 측정 프로젝트"
git push
```

다른 PC에서:
```bash
git clone <repository-url>
cd benchmark_app
./measure_build.sh
```

## 🔍 사전 요구사항

- ✅ Flutter SDK (최신 버전 권장)
- ✅ Android SDK
- ✅ 인터넷 연결 (의존성 다운로드용)

확인 방법:
```bash
flutter doctor -v
```

## 📈 결과 비교 예시

| PC | CPU | 메모리 | APK 빌드 | 총 시간 |
|----|-----|--------|----------|---------|
| MacBook Pro M1 | Apple M1 | 16GB | 45초 | 98초 |
| Windows Desktop | i7-10700K | 32GB | 38초 | 88초 |
| Linux Workstation | Ryzen 9 5950X | 64GB | 32초 | 72초 |

## 📚 추가 문서

- **QUICK_START.md** - 가장 빠르게 시작하는 방법
- **USAGE_EXAMPLE.md** - 상세한 사용 예제 및 시나리오
- **benchmark_app/README.md** - 프로젝트 상세 설명

## 🛠️ 문제 해결

### Flutter를 찾을 수 없음
```bash
which flutter
export PATH="$PATH:/path/to/flutter/bin"
```

### Android SDK 오류
```bash
flutter doctor -v
```

### 권한 오류
```bash
chmod +x *.sh
```

## 💡 측정 팁

1. 첫 실행은 Gradle 다운로드로 시간이 더 걸립니다
2. 정확한 측정을 위해 백그라운드 앱을 종료하세요
3. 여러 번 측정하여 평균값을 사용하세요
4. 동일한 네트워크 환경에서 측정하세요

## 🎬 시작하기

자세한 내용은 **QUICK_START.md**를 참조하세요!

```bash
# 지금 바로 시작!
cd benchmark_app
chmod +x *.sh
./measure_build.sh
```

## 📝 라이선스

이 프로젝트는 자유롭게 사용 가능합니다.

---

**Happy Benchmarking! 🚀**
