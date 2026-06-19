# sec_timer (급여 카운터)

실시간으로 일하는 동안 얼마를 버는지 보여주는 앱.

## 기능

- 실시간 카운터: 출근 버튼 누르면 초당 급여가 올라가는 걸 봄
- 수입 요약: 시급/일급/주급/월급/연봉 한눈에 보기
- 재미 통계: 화장실 5분, 점심시간 1시간에 얼마 버는지
- 설정 저장: 앱 껐다 켜도 유지

## 지원 플랫폼

- iOS
- Android
- macOS
- Web

---

## Windows 개발 환경 설정 가이드

### 1. Flutter SDK 설치

1. https://docs.flutter.dev/get-started/install/windows/mobile 접속
2. `flutter_windows_x.x.x-stable.zip` 다운로드
3. 원하는 경로에 압축 해제 (예: `C:\dev\flutter`)
4. 환경 변수 설정:
   - `시스템 속성` → `환경 변수` → `Path` 편집
   - `C:\dev\flutter\bin` 추가
5. 터미널 재시작 후 확인:
   ```cmd
   flutter --version
   ```

### 2. Git 설치

1. https://git-scm.com/download/win 에서 다운로드 및 설치
2. 설치 시 기본 옵션 유지

### 3. Android Studio 설치 (Android 빌드용)

1. https://developer.android.com/studio 에서 다운로드 및 설치
2. 첫 실행 시 Setup Wizard 따라가기 (Android SDK 자동 설치됨)
3. SDK 설치 완료 후 터미널에서:
   ```cmd
   flutter config --android-sdk "C:\Users\{사용자명}\AppData\Local\Android\Sdk"
   flutter doctor --android-licenses
   ```
   라이선스 동의 질문에 전부 `y` 입력

### 4. Visual Studio 설치 (Windows 데스크톱 빌드용, 선택)

Windows 네이티브 앱으로도 빌드하고 싶다면:

1. https://visualstudio.microsoft.com/downloads/ 에서 Community 버전 설치
2. 설치 시 "C++를 사용한 데스크톱 개발" 워크로드 선택
3. 설치 후:
   ```cmd
   flutter create . --platforms windows
   ```

### 5. 프로젝트 클론 및 실행

```cmd
git clone https://github.com/dewey777/sec_timer.git
cd sec_timer
flutter pub get
```

#### Web으로 실행 (가장 간단)
```cmd
flutter run -d chrome
```

#### Android 에뮬레이터로 실행
1. Android Studio 열기
2. Device Manager → Create Virtual Device → 원하는 기기 선택 → 시스템 이미지 다운로드 → Finish
3. 에뮬레이터 실행 후:
   ```cmd
   flutter run
   ```

#### 실제 Android 기기로 실행
1. 핸드폰 설정 → 개발자 옵션 활성화 → USB 디버깅 켜기
2. USB 연결 후:
   ```cmd
   flutter devices
   flutter run -d {디바이스ID}
   ```

### 6. 환경 확인

```cmd
flutter doctor
```

모든 항목에 ✓ 가 뜨면 준비 완료. 문제 있으면 안내 메시지 따라 해결.

### 자주 발생하는 문제

| 증상 | 해결 |
|------|------|
| `flutter`를 찾을 수 없음 | Path 환경 변수에 `C:\dev\flutter\bin` 추가 후 터미널 재시작 |
| Android SDK 못 찾음 | `flutter config --android-sdk` 경로 확인 |
| 라이선스 동의 안 됨 | `flutter doctor --android-licenses` 실행 후 전부 y |
| Gradle 빌드 실패 | Android Studio에서 프로젝트 열고 Sync 한 번 실행 |
| Chrome 못 찾음 | Chrome 브라우저 설치 필요 |

---

## macOS 개발 환경 설정

```bash
brew install --cask flutter
brew install --cask android-studio
brew install cocoapods

cd sec_timer
flutter pub get
flutter run -d chrome
```

iOS/macOS 네이티브 빌드는 Xcode 설치 필요 (App Store에서 무료).
