# GitHub 푸시 간단 가이드

Git 커밋까지 완료되었습니다! 이제 GitHub에 업로드하는 방법을 안내합니다.

## ✅ 현재 상태

- [x] Git 저장소 초기화 완료
- [x] 파일 추가 및 커밋 완료
- [ ] GitHub 저장소 생성 필요
- [ ] 원격 저장소 연결 필요
- [ ] GitHub에 푸시 필요

## 🚀 3단계로 GitHub에 업로드하기

### 1단계: GitHub 저장소 생성

1. 브라우저에서 접속: https://github.com/new

2. 저장소 설정:
   ```
   Repository name: flutter-build-speed-benchmark
   Description: Flutter 빌드 속도 측정 및 비교 도구
   Public/Private: Public 선택 (공개)

   ❌ Add a README file 체크 해제
   ❌ Add .gitignore 체크 해제
   ❌ Choose a license 체크 해제
   ```

3. **Create repository** 클릭

### 2단계: 원격 저장소 연결

GitHub 저장소 생성 후 표시되는 URL을 복사하세요.

터미널에서 실행:

```bash
cd /Users/wykim/flutter_build_speed

# 본인의 GitHub 사용자명으로 변경하세요
git remote add origin https://github.com/YOUR_USERNAME/flutter-build-speed-benchmark.git
```

**예시 (사용자명이 syrikx인 경우):**
```bash
git remote add origin https://github.com/syrikx/flutter-build-speed-benchmark.git
```

### 3단계: GitHub에 푸시

```bash
git push -u origin main
```

사용자명과 비밀번호(또는 Personal Access Token)를 입력하세요.

## 🎉 완료!

푸시가 완료되면 다음 URL에서 확인 가능합니다:
```
https://github.com/YOUR_USERNAME/flutter-build-speed-benchmark
```

## 📦 Release 만들기 (선택사항)

사용자들이 압축 파일을 다운로드할 수 있도록 Release를 생성하세요.

### 압축 파일 생성 (이미 생성되어 있음)

```bash
cd /Users/wykim/flutter_build_speed
ls -lh flutter_build_benchmark.*
```

### GitHub에서 Release 생성

1. 저장소 페이지에서 **Releases** 클릭
2. **Create a new release** 클릭
3. 다음 정보 입력:

   ```
   Tag: v1.0.0
   Title: Flutter 빌드 속도 측정 도구 v1.0.0
   Description:

   ## 🎯 Flutter 빌드 속도 측정 도구

   여러 PC 환경에서 Flutter 빌드 성능을 자동으로 측정하고 비교합니다.

   ### ✨ 주요 기능
   - ⚡ Flutter 빌드 시간 자동 측정
   - 📊 시스템 정보 자동 수집
   - 📝 마크다운 리포트 생성
   - 🖥️ 크로스 플랫폼 지원

   ### 📥 사용 방법

   **Linux/macOS:**
   ```bash
   tar -xzf flutter_build_benchmark.tar.gz
   cd benchmark_app
   chmod +x *.sh
   ./measure_build.sh
   ```

   **Windows:**
   ```bash
   unzip flutter_build_benchmark.zip
   cd benchmark_app
   bash measure_build.sh
   ```
   ```

4. **Attach binaries** 섹션에 파일 드래그:
   - `flutter_build_benchmark.tar.gz`
   - `flutter_build_benchmark.zip`

5. **Publish release** 클릭

## 🔗 배포 완료 체크리스트

- [ ] GitHub 저장소 생성
- [ ] 원격 저장소 연결
- [ ] GitHub에 푸시
- [ ] Release 생성 (v1.0.0)
- [ ] 압축 파일 첨부
- [ ] README 확인
- [ ] 다른 PC에서 clone 테스트

## 📝 추가 설정 (선택사항)

### Repository Topics 추가

저장소 페이지 상단의 **About** → ⚙️ 아이콘 클릭

Topics 추가:
```
flutter, benchmark, build-speed, performance, android, cross-platform, ci-cd
```

### GitHub Pages 활성화 (문서 호스팅)

Settings → Pages → Source: `main` branch 선택

## 🎯 사용자 다운로드 방법

### 방법 1: Release에서 다운로드 (권장)

```bash
# Linux/macOS
wget https://github.com/YOUR_USERNAME/flutter-build-speed-benchmark/releases/download/v1.0.0/flutter_build_benchmark.tar.gz
tar -xzf flutter_build_benchmark.tar.gz
cd benchmark_app
./measure_build.sh
```

### 방법 2: Git Clone

```bash
git clone https://github.com/YOUR_USERNAME/flutter-build-speed-benchmark.git
cd flutter-build-speed-benchmark/benchmark_app
chmod +x *.sh
./measure_build.sh
```

## 🔄 업데이트 방법

프로젝트 수정 후:

```bash
cd /Users/wykim/flutter_build_speed

git add .
git commit -m "업데이트 내용 설명"
git push origin main
```

## 💡 문제 해결

### "fatal: remote origin already exists"

```bash
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
```

### "Permission denied (publickey)"

HTTPS 방식으로 변경:
```bash
git remote set-url origin https://github.com/YOUR_USERNAME/REPO_NAME.git
```

### 인증 오류

Personal Access Token 생성:
1. GitHub Settings → Developer settings → Personal access tokens
2. Generate new token (classic)
3. repo 권한 체크
4. 생성된 토큰을 비밀번호 대신 사용

---

**준비 완료! GitHub에 업로드하여 전 세계와 공유하세요! 🚀**
