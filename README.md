# 목차
- [프로젝트 소개](#프로젝트-소개)
- [프로젝트 개요](#프로젝트-개요)
- [주요 기능 및 구현 화면](#주요-기능-및-구현-화면)
- [시스템 아키텍처](#시스템-아키텍처)
- [폴더 구조](#폴더-구조)
- [핵심 기능 구현 및 기술적 고민](#핵심-기능-구현-및-기술적-고민)
- [배포 및 출시](#배포-및-출시)

# 프로젝트 소개
- 데이링은 커플이 서로의 개인 일정과 함께하는 일정을 한곳에서 확인하고 관리할 수 있는 일정 관리 앱입니다.

# 프로젝트 개요
| 항목 | 내용 |
| --- | --- |
| 개발 기간 | 2026.09.28 ~ 진행 중 |
| 개발 인원 | 1인 |
| 기여도 | 기획, 디자인, 개발, 테스트 및 배포 (100%) |
| 지원 플랫폼 | Android, iOS (지원 예정) |
| 개발 언어 | Dart |
| Flutter SDK | 3.41.9 (stable) |
| Dart SDK | 3.11.5 |
| 핵심 패키지 | Riverpod, Dio, Flutter Secure Storage, Table Calendar |
| 개발 환경 | Windows, macOS, Visual Studio Code |
| 테스트 기기 | Galaxy S10 (Android 12), iPhone 13 mini (iOS 27.2.1) |
| 테스트 | Flutter Test, Mobile MCP |
| CI | GitHub Actions |
| 버전 관리 | Git, GitHub |

# 주요 기능 및 구현 화면
- 회원 관리: 회원가입, 로그인, 자동 로그인, 로그아웃, 회원탈퇴
- 커플 연결: 초대 코드, 초대 수락 및 거절, 연결 해제
- 일정 관리: 개인 및 커플 일정 등록, 조회, 수정, 삭제
- 반복 일정: 매일, 매주, 매월, 매년 반복 및 종료일 설정
- 일정 필터링: 전체, 나, 상대방, 우리 일정
- 프로필 관리: 닉네임, 프로필 이미지, 만난 날짜 설정
  
| 홈 화면 | 일정 관리 | 일정 추가 |
| :---: | :---: | :---: |
| <img width="250" alt="홈 화면" src="https://github.com/user-attachments/assets/650a0f0e-ef51-416a-b68c-c86fef0baad3" /> | <img width="250" alt="일정 관리" src="https://github.com/user-attachments/assets/24a05164-4331-4400-b5b3-f8a2e8fdfa39" /> | <img width="250" alt="일정 추가" src="https://github.com/user-attachments/assets/1189a2fb-9659-4744-bfcd-cb9aae13bdf6" /> |
| **반복 일정 설정** | **커플 연결 관리** | **마이페이지** |
| <img width="250" alt="반복 일정 설정" src="https://github.com/user-attachments/assets/1798c7ac-0022-41fc-91ea-30181b2d2d35" /> | <img width="250" alt="커플 연결 관리" src="https://github.com/user-attachments/assets/f38bcdb4-7c28-42ee-a587-801ac2ce6e89" /> | <img width="250" alt="마이페이지" src="https://github.com/user-attachments/assets/d8e28fc3-90a5-4225-bd73-cb45b7fb9045" /> |



# 시스템 아키텍처
<img width="1774" height="887" alt="image" src="https://github.com/user-attachments/assets/2e2b5e2e-6a9f-49bc-8fcb-7fe4e412859e" />

# 폴더 구조
```text
lib/
├── main.dart
├── app/
│   ├── theme/
│   └── widgets/
├── core/
│   ├── network/
│   └── storage/
└── features/
    ├── auth/
    ├── couple/
    ├── home/
    ├── main/
    ├── my/
    └── schedule/
```
- 기능 중심(Feature-first) 구조를 적용하여 기능별로 코드를 분리하고,
공통 모듈을 별도로 관리하도록 구성했습니다.

# 핵심 기능 구현 및 기술적 고민
## 1. Data와 Presentation 레이어 분리

화면에서 직접 API를 호출하면 UI 코드와 데이터 처리 로직이
혼재되어 유지보수가 어려워질 수 있다고 판단했습니다.

이를 개선하기 위해 기능별로 Data와 Presentation 레이어를
구분하고, 각 클래스의 역할을 분리했습니다.

**일정 등록 시 데이터 흐름**

```text
ScheduleFormPage
      ↓
ScheduleCreateNotifier
      ↓
ScheduleRepository
      ↓
ScheduleApi
      ↓
Spring Boot REST API
```

### 역할 분리

| 구성 요소 | 역할 |
| --- | --- |
| Page | 화면 구성, 사용자 입력 및 결과 표시 |
| Notifier | 비동기 상태 관리 및 기능 실행 |
| Repository | 데이터 접근 로직 관리 |
| API | Dio를 이용한 HTTP 요청 및 응답 처리 |

### 구현 예시: 일정 등록

**ScheduleRepository**

```dart
Future<void> createSchedule(ScheduleCreateRequest request) {
  return _scheduleApi.createSchedule(request);
}
```

**ScheduleApi**

```dart
Future<void> createSchedule(ScheduleCreateRequest request) async {
  await _dio.post('/api/schedules', data: request.toJson());
}
```

Repository를 통해 데이터에 접근하고,
실제 HTTP 요청은 API 클래스에서 담당하도록 구성했습니다.

이를 통해 화면 구성과 네트워크 통신의 책임을 분리하고,
API 변경 시 UI 코드에 미치는 영향을 줄이도록 설계했습니다.

**관련 소스 코드**
- [ScheduleFormPage](./lib/features/schedule/presentation/pages/schedule_form_page.dart)
- [ScheduleCreateNotifier](./lib/features/schedule/presentation/providers/schedule_create_notifier.dart)
- [ScheduleRepository](./lib/features/schedule/data/repositories/schedule_repository.dart)
- [ScheduleApi](./lib/features/schedule/data/datasources/schedule_api.dart)

## 2. Dio Interceptor를 활용한 토큰 자동 재발급

Access Token이 만료될 때마다 사용자에게 다시 로그인을 요구하거나,
개별 API마다 토큰 재발급 로직을 작성하는 것은 비효율적이라고 판단했습니다.

이를 해결하기 위해 Dio Interceptor를 활용하여 인증 및 토큰 재발급
로직을 공통 네트워크 계층에서 처리하도록 구현했습니다.

### 토큰 재발급 처리 흐름

1. Access Token을 포함하여 API 요청
2. 서버로부터 401 Unauthorized 응답 수신
3. Refresh Token을 이용하여 토큰 재발급
4. 새로운 토큰을 저장하고 기존 API 재요청

### 중복 재발급 및 무한 재시도 방지

여러 API 요청에서 동시에 401 응답이 발생할 경우
토큰 재발급 요청이 중복될 수 있습니다.

이를 방지하기 위해 `_refreshFuture`를 사용하여
진행 중인 토큰 재발급 작업을 공유하도록 구현했습니다.

```dart
if (_refreshFuture != null ||
    oldAccessToken == 'Bearer $currentAccessToken') {
  final refreshFuture = _refreshFuture ??= _refreshTokens();

  try {
    await refreshFuture;
  } finally {
    if (identical(_refreshFuture, refreshFuture)) {
      _refreshFuture = null;
    }
  }
}
```

기존 요청에 사용된 Access Token과 현재 저장된 Access Token을
비교하여, 이미 토큰이 재발급된 경우 불필요한 재발급 요청을
방지했습니다.

또한 `retried` 플래그를 사용하여 재요청한 API에서
다시 401 응답이 발생하더라도 무한 재시도가 발생하지 않도록 처리했습니다.

이를 통해 인증 처리 로직의 중복을 줄이고,
Refresh Token이 유효한 경우 Access Token이 만료되더라도
다시 로그인하지 않고 서비스를 이용할 수 있도록 구현했습니다.

**관련 소스 코드**
- [AuthInterceptor](./lib/core/network/auth_interceptor.dart)
- [DioClient](./lib/core/network/dio_client.dart)
- [TokenStorage](./lib/core/storage/token_storage.dart)

## 3. Riverpod을 활용한 상태 관리

사용자 정보, 커플 정보, 월별 일정 등 여러 화면에서 사용하는
데이터를 관리하기 위해 Riverpod을 적용했습니다.

기능별 Provider와 Notifier를 구성하여 상태 관리의 책임을 분리했습니다.

| Provider | 관리 대상 |
| --- | --- |
| userInfoProvider | 로그인한 사용자 정보 |
| coupleProvider | 커플 연결 정보 |
| receivedInvitationsProvider | 받은 커플 초대 |
| monthlySchedulesProvider | 월별 일정 정보 |

### 일정 변경에 따른 상태 갱신

월별 일정은 `FutureProvider.family`를 사용하여
연도와 월을 기준으로 데이터를 조회하도록 구현했습니다.

```dart
final monthlySchedulesProvider =
    FutureProvider.family<List<ScheduleListResponse>, ({int year, int month})>(
      (ref, date) {
        final repository = ref.read(scheduleRepositoryProvider);

        return repository.getMonthlySchedules(date.year, date.month);
      },
    );
```

일정 등록에 성공하면 `ref.invalidate()`를 사용하여
기존 조회 상태를 무효화하고 변경된 데이터를 다시 조회하도록 구성했습니다.

```dart
ref.invalidate(monthlySchedulesProvider);
```

이를 통해 일정 변경 후 화면에서 직접 API를 다시 호출하지 않고,
Provider를 통해 변경된 데이터를 반영할 수 있도록 구현했습니다.

**관련 소스 코드**
- [UserInfoProvider](./lib/features/auth/presentation/providers/user_info_provider.dart)
- [CoupleProvider](./lib/features/couple/presentation/providers/couple_provider.dart)
- [MonthlySchedulesProvider](./lib/features/schedule/presentation/providers/monthly_schedules_provider.dart)
- [ScheduleCreateNotifier](./lib/features/schedule/presentation/providers/schedule_create_notifier.dart)

## 4. 유지보수성과 가독성을 고려한 UI 구성

### 공통 테마 관리

화면마다 색상과 텍스트 스타일을 직접 정의하면
디자인 변경 시 여러 파일을 수정해야 하는 문제가 발생할 수 있습니다.

이를 방지하기 위해 색상, ColorScheme, TextTheme을
별도의 클래스로 분리하여 공통 테마를 관리했습니다.

| 클래스 | 역할 |
| --- | --- |
| AppColors | 앱에서 사용하는 공통 색상 정의 |
| AppColorScheme | 색상 체계 관리 |
| AppTextTheme | 텍스트 스타일 관리 |
| AppTheme | 앱 전체 테마 구성 |

**관련 소스 코드**
- [AppColors](./lib/app/theme/app_colors.dart)
- [AppColorScheme](./lib/app/theme/app_color_scheme.dart)
- [AppTextTheme](./lib/app/theme/app_text_theme.dart)
- [AppTheme](./lib/app/theme/app_theme.dart)

### 재사용 가능한 위젯 구성

반복적으로 사용되는 UI 요소를 별도의 위젯으로 분리하여
코드 중복을 줄이고 UI의 일관성을 유지하도록 구성했습니다.

| 위젯 | 역할 |
| --- | --- |
| [AuthField](./lib/features/auth/presentation/widgets/auth_field.dart) | 인증 관련 입력 필드 |
| [ProfileAvatar](./lib/features/my/presentation/widgets/profile_avatar.dart) | 프로필 이미지 표시 |
| [SettingRow](./lib/features/my/presentation/widgets/setting_row.dart) | 설정 메뉴 구성 |
| [ScheduleCard](./lib/features/schedule/presentation/widgets/schedule_card.dart) | 일정 정보 표시 |
| [PickerField](./lib/features/schedule/presentation/widgets/picker_field.dart) | 일정 입력 관련 선택 필드 |

# 배포 및 출시

| 플랫폼 | 출시 현황 |
| --- | --- |
| Android | Google Play 비공개 테스트 진행 중 |
| iOS | 실기기 테스트 진행 중 |

## 관련 링크
- [개인정보 처리방침](https://kobeay.github.io/dayring/privacy.html)
- [서버 GitHub](https://github.com/kobeay/couple-schedule-server)
