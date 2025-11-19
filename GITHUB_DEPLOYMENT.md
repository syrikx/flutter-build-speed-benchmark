# GitHub 배포 가이드

이 문서는 Flutter 빌드 속도 측정 프로젝트를 GitHub에 업로드하고 배포하는 방법을 설명합니다.

## 📋 목차

1. [GitHub 저장소 생성](#github-저장소-생성)
2. [로컬 저장소 설정](#로컬-저장소-설정)
3. [GitHub에 푸시](#github에-푸시)
4. [Release 생성](#release-생성)
5. [다른 사용자가 사용하는 방법](#다른-사용자가-사용하는-방법)

## 🔧 GitHub 저장소 생성

### 1. GitHub 웹사이트에서 새 저장소 생성

1. https://github.com/new 접속
2. 저장소 정보 입력:
   - **Repository name**: `flutter-build-speed-benchmark`
   - **Description**: `Flutter 빌드 속도 측정 및 비교 도구 - 다양한 PC 환경에서 빌드 성능 벤치마크`
   - **Public** 또는 **Private** 선택
   - **Add a README file**: ❌ 체크 해제 (이미 README.md가 있음)
   - **Add .gitignore**: ❌ 체크 해제 (이미 .gitignore가 있음)
   - **Choose a license**: MIT License 권장
3. **Create repository** 클릭

## 💻 로컬 저장소 설정

### 자동 설정 (권장)

```bash
cd /Users/wykim/flutter_build_speed
chmod +x 20251119_git_init_push.sh
./20251119_git_init_push.sh
```

이 스크립트는 다음을 수행합니다:
- Git 저장소 초기화
- 파일 추가 및 커밋
- 다음 단계 안내

### 수동 설정

```bash
cd /Users/wykim/flutter_build_speed

# Git 저장소 초기화
git init

# 파일 추가
git add .

# 커밋
git commit -m "Flutter 빌드 속도 측정 프로젝트 초기 커밋"

# 브랜치 이름을 main으로 변경
git branch -M main
```

## 🚀 GitHub에 푸시

GitHub 저장소 생성 후 표시되는 URL을 사용하세요.

### HTTPS 방식 (권장 - 간단함)

```bash
# 원격 저장소 추가
git remote add origin https://github.com/YOUR_USERNAME/flutter-build-speed-benchmark.git

# 푸시
git push -u origin main
```

### SSH 방식 (SSH 키 설정이 되어있는 경우)

```bash
# 원격 저장소 추가
git remote add origin git@github.com:YOUR_USERNAME/flutter-build-speed-benchmark.git

# 푸시
git push -u origin main
```

### 예시

만약 GitHub 사용자 이름이 `syrikx`라면:

```bash
git remote add origin https://github.com/syrikx/flutter-build-speed-benchmark.git
git push -u origin main
```

## 📦 Release 생성 (압축 파일 배포)

사용자들이 쉽게 다운로드할 수 있도록 Release를 생성하세요.

### 1. GitHub Release 페이지 접속

```
https://github.com/YOUR_USERNAME/flutter-build-speed-benchmark/releases/new
```

### 2. Release 정보 입력

- **Tag version**: `v1.0.0`
- **Release title**: `Flutter 빌드 속도 측정 도구 v1.0.0`
- **Description**:

```markdown
## 🎯 Flutter 빌드 속도 측정 도구

여러 PC 환경에서 동일한 Flutter 프로젝트의 빌드 속도를 자동으로 측정하고 비교하는 도구입니다.

### ✨ 주요 기능

- ⚡ Flutter 빌드 시간 자동 측정 (APK, App Bundle)
- 📊 시스템 정보 자동 수집 (CPU, 메모리, OS)
- 📝 마크다운 형식 리포트 자동 생성
- 🖥️ 크로스 플랫폼 지원 (macOS, Linux, Windows)
- 📈 여러 PC 간 성능 비교 용이

### 📥 다운로드 및 사용 방법

**Linux/macOS:**
```bash
tar -xzf flutter-build-benchmark.tar.gz
cd benchmark_app
chmod +x *.sh
./measure_build.sh
```

**Windows:**
```bash
unzip flutter-build-benchmark.zip
cd benchmark_app
bash measure_build.sh
```

### 📋 사전 요구사항

- Flutter SDK
- Android SDK
- 인터넷 연결

자세한 사용법은 [README.md](https://github.com/YOUR_USERNAME/flutter-build-speed-benchmark#readme)를 참조하세요.
```

### 3. 압축 파일 첨부

**옵션 1: 로컬에서 생성한 압축 파일 업로드**

1. 로컬에서 압축 파일 생성:
   ```bash
   cd /Users/wykim/flutter_build_speed
   ./20251119_create_archive.sh
   ```

2. GitHub Release 페이지에서 파일 업로드:
   - `flutter_build_benchmark.tar.gz`
   - `flutter_build_benchmark.zip`

**옵션 2: GitHub Actions로 자동 생성 (고급)**

나중에 자동화할 수 있습니다.

### 4. Publish Release

**Publish release** 버튼을 클릭하여 릴리즈를 공개합니다.

## 👥 다른 사용자가 사용하는 방법

### 방법 1: Release에서 다운로드 (권장)

```bash
# Linux/macOS
wget https://github.com/YOUR_USERNAME/flutter-build-speed-benchmark/releases/download/v1.0.0/flutter_build_benchmark.tar.gz
tar -xzf flutter_build_benchmark.tar.gz
cd benchmark_app
chmod +x *.sh
./measure_build.sh
```

```bash
# Windows
# GitHub Release 페이지에서 flutter_build_benchmark.zip 다운로드
unzip flutter_build_benchmark.zip
cd benchmark_app
bash measure_build.sh
```

### 방법 2: Git Clone

```bash
git clone https://github.com/YOUR_USERNAME/flutter-build-speed-benchmark.git
cd flutter-build-speed-benchmark/benchmark_app
chmod +x *.sh
./measure_build.sh
```

## 📝 저장소 설정 권장사항

### GitHub Repository Settings

1. **About** (저장소 설명)
   - Description: `Flutter 빌드 속도 측정 및 비교 도구`
   - Website: (선택사항)
   - Topics: `flutter`, `benchmark`, `build-speed`, `performance`, `android`

2. **README.md**
   - 이미 포함되어 있음 ✓

3. **License**
   - MIT License 권장

## 🔄 업데이트 방법

프로젝트를 수정한 후 GitHub에 업데이트:

```bash
cd /Users/wykim/flutter_build_speed

# 변경사항 추가
git add .

# 커밋
git commit -m "업데이트 내용 설명"

# 푸시
git push origin main
```

새로운 릴리즈 생성:

1. 태그 생성: `v1.1.0`, `v1.2.0` 등
2. Release 페이지에서 새 릴리즈 생성
3. 업데이트된 압축 파일 첨부

## 🎯 완성된 저장소 URL 예시

```
https://github.com/syrikx/flutter-build-speed-benchmark
```

사용자들은 이 URL을 통해:
- README 확인
- Release에서 압축 파일 다운로드
- Git clone하여 사용
- Issues로 문제 보고
- Pull Request로 기여

## 📊 저장소 홍보

1. **GitHub Topics** 추가:
   - `flutter`
   - `benchmark`
   - `performance`
   - `build-speed`
   - `android`
   - `cross-platform`

2. **README.md에 배지 추가** (선택사항):
   ```markdown
   ![GitHub release](https://img.shields.io/github/v/release/YOUR_USERNAME/flutter-build-speed-benchmark)
   ![GitHub stars](https://img.shields.io/github/stars/YOUR_USERNAME/flutter-build-speed-benchmark)
   ![License](https://img.shields.io/github/license/YOUR_USERNAME/flutter-build-speed-benchmark)
   ```

3. **Flutter 커뮤니티에 공유**:
   - Reddit: r/FlutterDev
   - Discord: Flutter Community
   - Twitter/X: #FlutterDev

## ✅ 체크리스트

배포 전 확인사항:

- [ ] .gitignore 설정 완료
- [ ] README.md 작성 완료
- [ ] 모든 스크립트 테스트 완료
- [ ] GitHub 저장소 생성
- [ ] Git 초기화 및 커밋
- [ ] GitHub에 푸시
- [ ] Release 생성 및 압축 파일 첨부
- [ ] README의 GitHub URL 업데이트
- [ ] 다른 PC에서 다운로드 테스트

---

모든 단계를 완료하면 누구나 GitHub에서 프로젝트를 다운로드하여 사용할 수 있습니다! 🎉
