# Flutter 빌드 속도 측정 프로젝트

여러 PC 환경에서 동일한 Flutter 프로젝트의 빌드 속도를 측정하고 비교하기 위한 자동화 도구입니다.

## 📋 목차

- [개요](#개요)
- [사전 요구사항](#사전-요구사항)
- [사용 방법](#사용-방법)
- [측정 항목](#측정-항목)
- [결과 파일](#결과-파일)
- [다른 PC에서 테스트하기](#다른-pc에서-테스트하기)

## 🎯 개요

이 프로젝트는 다음을 측정합니다:
- Flutter 의존성 설치 시간 (`flutter pub get`)
- APK 빌드 시간 (`flutter build apk --release`)
- App Bundle 빌드 시간 (`flutter build appbundle --release`)
- 시스템 하드웨어 정보 (CPU, 메모리, OS 등)

## ✅ 사전 요구사항

- Flutter SDK 설치 (https://flutter.dev/docs/get-started/install)
- Android SDK 설치
- Git (선택사항, 프로젝트 배포용)

### Flutter 설치 확인

```bash
flutter --version
flutter doctor
```

## 🚀 사용 방법

### 1. 프로젝트 압축 해제

```bash
# 압축 파일 다운로드 후
unzip flutter_build_speed.zip
# 또는
tar -xzf flutter_build_speed.tar.gz

cd benchmark_app
```

### 2. 스크립트 실행 권한 부여

```bash
chmod +x *.sh
```

### 3. 빌드 속도 측정 실행

```bash
./measure_build.sh
```

**실행 순서:**
1. 시스템 정보 수집
2. Flutter 클린 (`flutter clean`)
3. 의존성 설치 시간 측정
4. APK 빌드 시간 측정
5. App Bundle 빌드 시간 측정
6. 결과 리포트 생성

### 4. 결과 확인

측정이 완료되면 `build_results/` 디렉토리에 다음 파일들이 생성됩니다:

```
build_results/
├── build_result_20251119_143052.txt      # 상세 빌드 로그
├── system_info_20251119_143052.txt       # 시스템 정보
└── report_20251119_143052.md             # 요약 리포트 (마크다운)
```

## 📊 측정 항목

### 1. 시스템 정보
- 운영체제 및 버전
- CPU 모델 및 코어 수
- 메모리 용량
- 디스크 사용량
- Flutter/Dart 버전

### 2. 빌드 시간
- **의존성 설치**: `flutter pub get` 실행 시간
- **APK 빌드**: Release 모드 APK 생성 시간
- **App Bundle 빌드**: Release 모드 AAB 생성 시간
- **총 소요 시간**: 위 세 항목의 합계

### 3. 성능 지표
- 빌드 속도 (빌드/시간)
- 시간당 처리량

## 📁 결과 파일

### build_result_YYYYMMDD_HHMMSS.txt
상세한 빌드 로그가 포함된 텍스트 파일입니다.

### system_info_YYYYMMDD_HHMMSS.txt
시스템 하드웨어 및 소프트웨어 정보가 담긴 파일입니다.

### report_YYYYMMDD_HHMMSS.md
읽기 쉬운 마크다운 형식의 요약 리포트입니다. 다음 정보를 포함합니다:
- 시스템 사양 요약
- 빌드 시간 비교표
- 성능 지표
- 다른 PC와 비교할 수 있는 템플릿

## 🖥️ 다른 PC에서 테스트하기

### 방법 1: 압축 파일로 배포

현재 PC에서:
```bash
cd /Users/wykim/flutter_build_speed
tar -czf flutter_build_benchmark.tar.gz benchmark_app/
# 또는
zip -r flutter_build_benchmark.zip benchmark_app/
```

다른 PC에서:
```bash
# 압축 해제
tar -xzf flutter_build_benchmark.tar.gz
# 또는
unzip flutter_build_benchmark.zip

# 실행
cd benchmark_app
chmod +x *.sh
./measure_build.sh
```

### 방법 2: Git으로 배포

현재 PC에서:
```bash
cd /Users/wykim/flutter_build_speed/benchmark_app
git init
git add .
git commit -m "Flutter 빌드 속도 측정 프로젝트 초기 커밋"
# GitHub 등에 푸시
```

다른 PC에서:
```bash
git clone <repository-url>
cd benchmark_app
chmod +x *.sh
./measure_build.sh
```

## 📈 결과 비교하기

각 PC에서 생성된 `report_*.md` 파일을 수집하여 비교하세요.

### 비교 예시

| PC | CPU | 메모리 | APK 빌드 | 총 시간 |
|----|-----|--------|----------|---------|
| MacBook Pro M1 | Apple M1 | 16GB | 45초 | 120초 |
| Windows Desktop | Intel i7-10700K | 32GB | 38초 | 95초 |
| Linux Workstation | AMD Ryzen 9 5950X | 64GB | 32초 | 85초 |

## 🛠️ 트러블슈팅

### Flutter 명령어를 찾을 수 없음
```bash
# Flutter PATH 확인
which flutter

# PATH 추가 (필요시)
export PATH="$PATH:/path/to/flutter/bin"
```

### Android SDK를 찾을 수 없음
```bash
# Android SDK 설정 확인
flutter doctor -v

# ANDROID_HOME 환경변수 설정 (필요시)
export ANDROID_HOME=/path/to/android/sdk
export PATH="$PATH:$ANDROID_HOME/tools:$ANDROID_HOME/platform-tools"
```

### 권한 오류
```bash
# 스크립트 실행 권한 부여
chmod +x *.sh
```

## 📝 참고사항

- 첫 빌드는 Gradle 캐시 생성 등으로 인해 더 오래 걸릴 수 있습니다.
- 동일한 조건에서 측정하려면 각 PC에서 `flutter clean` 후 측정하세요.
- 인터넷 속도가 의존성 설치 시간에 영향을 줄 수 있습니다.
- 백그라운드 프로세스가 측정 결과에 영향을 줄 수 있으므로 가능한 한 다른 프로그램을 종료하고 측정하세요.

## 📄 라이선스

이 프로젝트는 Flutter 기본 템플릿을 기반으로 하며, 측정 도구는 자유롭게 사용 가능합니다.

## 🤝 기여

개선 사항이나 버그 리포트는 언제든 환영합니다!
