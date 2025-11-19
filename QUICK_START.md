# 빠른 시작 가이드

## 🎯 목적

여러 PC에서 동일한 Flutter 프로젝트 빌드 속도를 측정하여 성능을 비교합니다.

## 📦 배포 파일

- `flutter_build_benchmark.tar.gz` (Linux/macOS용)
- `flutter_build_benchmark.zip` (Windows용)

## 🚀 사용 방법

### 1단계: 압축 해제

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

### 2단계: 스크립트 권한 부여 (Linux/macOS만)

```bash
chmod +x *.sh
```

### 3단계: 빌드 속도 측정 실행

**Linux/macOS:**
```bash
./measure_build.sh
```

**Windows (Git Bash 또는 WSL):**
```bash
bash measure_build.sh
```

### 4단계: 결과 확인

`build_results/` 디렉토리에서 다음 파일들을 확인하세요:

- `report_[타임스탬프].md` - 읽기 쉬운 요약 리포트
- `build_result_[타임스탬프].txt` - 상세 빌드 로그
- `system_info_[타임스탬프].txt` - 시스템 정보

## 📊 측정 항목

1. **의존성 설치 시간** (`flutter pub get`)
2. **APK 빌드 시간** (`flutter build apk --release`)
3. **App Bundle 빌드 시간** (`flutter build appbundle --release`)

## ⏱️ 예상 소요 시간

- 고성능 PC: 약 2-5분
- 중급 사양 PC: 약 5-10분
- 저사양 PC: 약 10-20분

## 🔍 주의사항

1. **첫 실행**: Gradle 다운로드로 인해 더 오래 걸릴 수 있습니다
2. **인터넷 연결**: 의존성 다운로드를 위해 필요합니다
3. **백그라운드 앱**: 정확한 측정을 위해 다른 프로그램을 종료하세요
4. **Android SDK**: Flutter와 Android SDK가 설치되어 있어야 합니다

## 🛠️ 문제 해결

### Flutter를 찾을 수 없음
```bash
# PATH 확인
which flutter

# Flutter 설치 확인
flutter doctor
```

### Android SDK 오류
```bash
flutter doctor -v
```

### 권한 오류 (Linux/macOS)
```bash
chmod +x *.sh
```

## 📈 결과 비교

각 PC에서 생성된 `report_*.md` 파일을 한 곳에 모아서 비교하세요.

### 비교 항목
- APK 빌드 시간
- 총 소요 시간
- CPU/메모리 사양
- Flutter 버전

## 📞 추가 도움말

자세한 내용은 `benchmark_app/README.md`를 참조하세요.
