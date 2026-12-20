<p align="center">
  <img src="icon.png" width="180" alt="AIShot icon">
</p>

<h1 align="center">AIShot</h1>

<p align="center">
  단축키 한 번: 스크린샷 → <b>지금 대화 중인 AI 앱에 바로</b>.<br>
  <i>Finder 뒤지기 없음 · 드래그&드롭 없음 · 메뉴 막대에서 목적지 바로 전환</i>
</p>

<p align="center"><a href="README.md">English</a></p>

---

일반 스크린샷은 <kbd>⌘⇧2</kbd> → 영역 드래그(<kbd>Space</kbd>로 창 선택, <kbd>Esc</kbd> 취소) → PNG가
기존 스크린샷 폴더에 저장되는 **동시에**, [메뉴 막대 또는 설정](#메뉴-막대)에서
고른 목적지로 들어간다:

| 목적지 설정 | 일반 스크린샷이 가는 곳 | 붙여넣는 형식 |
|---|---|---|
| 특정 앱 — Claude, Antigravity, ChatGPT, Codex, Muse 또는 다른 앱 | 무엇이 최전면이었든 그 앱. 필요하면 기본적으로 AIShot이 앱을 실행 | **자동**, **PNG 이미지**, **파일 경로** 중 설정 가능 |
| 터미널 — Ghostty, iTerm2, Terminal, WezTerm, kitty, Warp | 그 안에 띄워 둔 CLI 에이전트 — Claude Code, Codex CLI, Gemini CLI. 터미널이 마지막으로 포커스하고 있던 창·탭·스플릿 | 이스케이프된 **파일 경로** + 자동 ⌘V, 원하면 이어서 <kbd>Enter</kbd> |
| 목적지 **Automatic** + 최전면 터미널·IDE — Ghostty, Terminal, iTerm2, kitty, WezTerm, Warp, VS Code, Antigravity, Cursor | 최전면 앱 | Paste as **Automatic**일 때: 이스케이프된 **파일 경로** + 자동 ⌘V |
| 목적지 **Automatic** + 최전면 AI 앱·브라우저 — Claude, Codex, ChatGPT, Gemini, Muse, Safari, Chrome | 최전면 앱 | Paste as **Automatic**일 때: **PNG 이미지** + 자동 ⌘V |
| 목적지 **Automatic** + 그 외 모든 앱 | 클립보드 복사만 하고 ⌘V는 보내지 않음 | Paste as **Automatic**일 때: 수동으로 붙여넣을 수 있는 **PNG 이미지** |
| **Dropover shelf** ([Dropover](https://dropoverapp.com) 설치 시) | Dropover shelf. 붙여넣지 않고 클립보드도 건드리지 않음 | 캡처 **파일** 자체 |

어느 목적지든 **Dropover shelf에도 넣기**를 켜면 붙여넣기는 그대로 하고 캡처 파일을
Dropover shelf에도 담는다([아래](#dropover-shelf)).

모든 스크린샷은 macOS 기본 파일명(`Screenshot 2026-07-08 at 11.09.27 AM.png`)의
**파일로도 저장**되므로 붙여넣기와 아카이빙이 한 동작에 끝난다.

**저장 폴더 설정은 필요 없음**: AIShot은 macOS가 ⌘⇧3/4/5 스크린샷을 저장하는 폴더에
그대로 저장한다. 스크린샷 폴더를 옮겨놨다면(시스템 설정 /
`defaults write com.apple.screencapture location`) 자동으로 따라간다.
일반 스크린샷과 **다른** 폴더에 AIShot 캡처만 모으고 싶을 때만 내장 폴더
선택창을 한 번 실행하면 된다:

```sh
open -nb space.techjuicelab.aishot --args --choose-dir
```

전체 우선순위: `--out DIR` 플래그 → 앱 자체 폴더(`--choose-dir` 또는
`defaults write space.techjuicelab.aishot saveDir ...`) → 시스템 스크린샷 폴더
→ `~/Desktop`(macOS 순정 기본값).

AIShot은 가벼운 **메뉴 막대 호스트** 하나를 상주시킨다. 호스트가 단축키를 받고
선택 화면도 직접 띄우므로, 앱을 새로 실행하느라 기다리지 않고 키를 누른 지
몇 ms 안에 십자선이 뜬다. 캡처한 뒤의 저장·붙여넣기는 매번 별도의 단기
프로세스가 맡아 끝나는 즉시 종료되므로, 목적지 앱이 느려도 메뉴가 멈추지 않는다.

선택 화면이 뜨기 전에 드래그를 시작해도 놓치지 않는다. AIShot이 그 드래그가
아래 창으로 가지 않게 붙잡아 두었다가, 선택 화면이 준비되면 같은 사각형을
다시 그려 캡처한다(자동 붙여넣기에 쓰는 손쉬운 사용 권한을 그대로 사용).

## iPhone으로 사진 찍기

<kbd>⌘⇧9</kbd>를 누르거나 AIShot 메뉴에서 **iPhone으로 사진 찍기…**를 고른다.
가까운 iPhone 또는 iPad에서 사진을 찍고 **사진 사용**을 누르면 AIShot이 기존 저장
폴더에 JPEG(`IMG_yyyyMMdd_HHmmss.jpg`)를 저장하고, 설정된 목적지와 붙여넣기 형식을
적용한다. 아이폰이나 Mac의 대기 창에서 취소할 수 있고, AIShot이 촬영을 처리하는 중에는
<kbd>Esc</kbd>로도 취소할 수 있다. 촬영을 취소하거나 연결할 기기가 없거나 사진을
가져오지 못하면 기존 클립보드를 유지한다.

**설정 → iPhone 사진**에서 저장용과 붙여넣기용 품질을 따로 지정한다. **원본 크기**는 전달받은
JPEG를 그대로 저장한다. **고화질**은 긴 변을 최대 2560px, **용량 절약**은 최대 1600px로
줄인다. **직접 설정**에서는 긴 변의 최대 길이(320~12000px)와 JPEG 품질(40~100%)을 지정한다.

붙여넣기 기본값은 **저장한 사진 사용**이다. **AI용 최적화**는 받은 JPEG가 긴 변 2,048px
이하이고 1MB 이하이면 그대로 사용한다. 그 밖의 사진에는 먼저 긴 변 최대 2,048px,
JPEG 품질 82%를 시도한다. Mac에서 한국어·영어 OCR로 받은 사진과 비교해 인식되던 글자가
빠지면 더 큰 JPEG 또는 원본 크기의 JPEG를 사용한다. 받은 사진에서 인식할 수 있는 글자를
기준으로 비교하므로 촬영할 때 작은 글자에 초점을 맞춘다. **직접 설정**에서 크기나 품질을
낮추면 작은 글자가 읽기 어려워질 수 있다.

**AI용 최적화**와 **직접 설정**은 대상 앱에 JPEG 이미지나 파일 경로를 전달한다.
JPEG가 저장본과 다르면 같은 폴더에 `-AI` 또는 `-Paste` 사본을 만든다.
**저장한 사진 사용**은 AIShot의 기존 PNG 또는 파일 경로 설정을 따른다.

Mac과 iPhone 또는 iPad에 이중 인증을 사용하는 같은 Apple 계정으로 로그인한다. Wi-Fi와
Bluetooth를 켜고 기기의 잠금을 푼 뒤 Mac 가까이에 둔다. 자동 붙여넣기에는 AIShot의
손쉬운 사용 권한이 필요하다. 기반이 된 ContinuityCapture의 단축키 촬영은 macOS 26에서
검증됐다.
[Apple의 연속성 카메라 요구 사항](https://support.apple.com/ko-kr/102332)

## 스크린샷에서 텍스트 복사

<kbd>⌘⇧1</kbd>을 누르거나 메뉴 막대의 **스크린샷 텍스트 복사…**를 고른 뒤 필요한 글자가 있는 영역을
드래그하면, Apple Vision이 한국어와 영어를 인식해 **텍스트만 클립보드에 복사**한다.
원하는 곳에서 <kbd>⌘V</kbd>로 붙여넣으면 된다. 인식은 Mac 안에서 처리하며
네트워크 연결이나 API 키가 필요 없다.

```sh
open -gnb space.techjuicelab.aishot --args --ocr
```

이 전용 모드는 목적지와 자동 붙여넣기 설정을 무시한다. 앱을 열거나 자동으로
붙여넣지 않으며, PNG는 기존 스크린샷 폴더에 그대로 저장한다. <kbd>Esc</kbd>로
취소하거나 인식된 글자가 없으면 기존 클립보드를 유지한다.

읽는 순서는 화면 배치를 따른다. 두 열로 나뉜 페이지는 왼쪽 열을 끝까지 읽은 뒤
오른쪽 열로 넘어가고(이전에는 두 열의 줄이 한 줄씩 섞였다), 한 행에 나란히 놓인
조각 — 표의 칸, 이름과 시간, 라벨과 값 — 은 한 줄로 합친다(넓은 간격은 탭이라
표를 스프레드시트에 붙여넣으면 칸이 유지된다). 문단 사이와 열이 바뀌는 곳에는 빈
줄이 들어간다. Vision이 같은 줄을 두 번 읽은 흔적(화면 가장자리에 닿은 줄 위에
겹친 낮은 신뢰도의 결과)은 버린다.

인식은 보통 0.2~0.5초 걸린다. 인식을 맡는 프로세스를 단축키와 함께 띄워, 영역을 고르는
동안 인식기를 미리 불러 두고 캡처가 생기는 즉시 읽기 때문이다. **macOS 업데이트 직후
첫 인식은 Vision이 모델을 다시 컴파일하느라 20초 안팎** 걸린다(모델 캐시가 macOS
빌드별로 따로 있다). AIShot은 로그인할 때 이 컴파일을 미리 해 두고, 그래도 인식이
길어지면 화면 위쪽에 **텍스트 인식 중…**을 띄운다. 그 표시가 사라지고
`✓ 텍스트 복사 완료`가 뜬 뒤에 붙여넣으면 된다. 텍스트가 복사되면 완료 표시가 떠 있는
동안에도 다음 캡처를 바로 시작할 수 있다.

## 스크롤 캡처 — 창 전체를 한 장으로

<kbd>⌘⇧8</kbd>을 누르면 화면이 어두워지고 커서 아래 창이 밝게 표시된다. 캡처할
창을 클릭하면(<kbd>Esc</kbd> 취소) AIShot이 그 창을 맨 위로 되감은 뒤 바닥까지
스크롤하며 촬영하고, 겹치는 부분을 맞춰 **한 장의 긴 PNG**로 이어붙인다. 결과는
일반 캡처와 똑같이 저장되고 지정한 목적지로 간다.

브라우저만이 아니라 **스크롤되는 창이면 대체로 동작한다** — Safari, Chrome,
Firefox, 네이티브 앱 모두. 창 안의 스크롤 위치를 밖에서는 알 수 없기 때문에
스크롤 양을 픽셀 단위로 맞춰보며 이음새를 찾는 방식이고, 그래서 다음 두 가지는
한계로 남는다:

- **좌우로 고정된 사이드바**(예: Wikipedia 목차)는 세로로 반복해서 나타난다.
  내용은 온전하지만 여백에 잔상이 남는다.
- 재생 중인 영상이나 무한 스크롤 페이지는 이음새를 찾지 못해 도중에 멈출 수 있다.
  이때도 그 지점까지는 정확한 이미지가 남는다.

창 아래쪽 가장자리를 덮는 것, 곧 창의 둥근 모서리와 아래에 떠 있는 바는 마지막
프레임에서만 가져온다. 그 위의 이음새에서는 같은 줄을 다음 프레임에서 가져오므로
둘 다 페이지 중간에 나타나지 않는다.

### 끝났다는 신호

캡처가 시작되면 시스템 스크린샷과 같은 셔터 소리가 나고, 끝나면 짧은 알림음과
함께 화면 위쪽에 `✓ 스크롤 캡처 완료 — 4개 프레임 · 2560×2027` 같은 패널이 잠깐
떴다 사라진다. 스크롤 캡처는 페이지에 따라 수십 초가 걸리고 그동안 화면에는
아무것도 없어서, 신호가 없으면 끝난 건지 멈춘 건지 알 수가 없다. 실패하면 다른
소리와 함께 이유를 설명하는 창이 뜬다.

복사와 붙여넣기는 패널이 사라진 뒤가 아니라 떠 있는 동안, 마지막 프레임을 찍고
1초 안에 이뤄진다.

알림 센터 배너도 권한이 허용돼 있으면 함께 뜬다. 다만 로컬 서명으로 빌드한
AIShot에는 macOS가 알림을 허용하지 않는 경우가 많아, 화면 패널 쪽이 실질적인
신호다.

```sh
defaults write space.techjuicelab.aishot scrollNotify -bool false   # 소리·알림 끄기
```

### 문자 인식 — 기본은 꺼져 있다

기본 동작은 스크린샷 그대로다: 전체 해상도 PNG를 저장하고 클립보드에 올린다.
문자 인식은 하지 않는다 — 긴 페이지에서는 캡처보다 인식이 더 오래 걸린다.

켜야 할 이유는 하나뿐이지만 중요하다. 이어붙인 페이지는 세로 3만 픽셀을 넘기기
일쑤인데 **Claude는 이미지를 긴 변 2576px로 줄여서 받는다.** 그림만 보내면 본문
글씨는 읽을 수 없는 크기로 도착한다. 긴 문서를 AI에게 읽히는 것이 목적이라면
**설정 → 스크롤 OCR**을 켜면 macOS Vision이 텍스트를 뽑아 함께 보낸다 — 이미지가
배치를, 텍스트가 내용을 담당한다. 한국어와 영어를 함께 인식하고, 네트워크도 API
키도 쓰지 않는다.

| 값 | 동작 |
|---|---|
| `off` (기본) | 문자 인식을 하지 않는다. 가장 빠르다 |
| `sidecar` | 이미지만 붙여넣고, 텍스트는 PNG 옆에 같은 이름의 `.txt`로 저장 |
| `doublePaste` | 이미지를 붙여넣은 뒤 클립보드를 텍스트로 바꿔 한 번 더 붙여넣는다. 그 사이에 새로 복사하면 두 번째 붙여넣기가 중단된다. 이미지 옆 .txt 파일에서 텍스트를 복사할 수 있다. |
| `textOnly` | 텍스트만 붙여넣는다 |
| `auto` | 세로 8000px이 넘으면 텍스트만, 그보다 짧으면 이미지와 텍스트 둘 다 |

Vision은 감당하지 못하는 조각을 받으면 오류 없이 글자 일부만, 또는 하나도 돌려주지
않는다. 그래서 AIShot은 페이지를 최대 3840×2400px 조각으로 나눠 읽고 — 5K 화면을 가득
채운 창처럼 그보다 넓으면 가로로도 겹치게 나눠 읽는다 — 내용이 보이는데 글자가 나오지
않은 구간은 한 번 더 읽는다. 긴 페이지는 세로 10,000px마다 몇 초씩 걸린다.

인식을 켜면 텍스트는 어느 방식이든 항상 `.txt`로도 저장된다. 클립보드는 사라지지만
파일은 남는다. **PNG는 어느 설정에서도 항상 전체 해상도로 저장된다** — 설정이
바꾸는 것은 클립보드로 무엇이 가느냐뿐이다.

```sh
defaults write space.techjuicelab.aishot scrollOcrMode doublePaste   # 기본 off
defaults write space.techjuicelab.aishot scrollMaxFrames -int 120   # 기본 60
```

`scrollMaxFrames`는 무한 스크롤 페이지에서 멈추지 않는 것을 막는 안전장치다.

## 메뉴 막대

`build.sh`는 메뉴 막대 호스트 하나를 설치해 즉시 시작하고, 사용자 LaunchAgent로
등록해 로그인할 때마다 다시 띄운다. 뷰파인더 아이콘을 누르면 다음 항목이 나온다:

- **Capture Screenshot…** — 단축키와 같은 일회성 영역 캡처를 시작.
- **스크린샷 텍스트 복사…** — 영역을 골라 인식한 텍스트만 클립보드에 복사.
- **Capture Scrolling Screenshot…** — 창을 골라 전체를 이어붙이는 캡처를 시작.
- **iPhone으로 사진 찍기…** — 가까운 iPhone 또는 iPad의 카메라를 열고 사진을 기존 목적지로 보낸다.
- **Destination: _현재 앱_** — **Automatic (Frontmost App)**과 설치된 프리셋
  사이를 빠르게 전환. 현재 선택에는 체크 표시가 붙고,
  **More Destinations in Settings…**에서 전체 선택창을 연다.
- **Dropover shelf에도 넣기** — Dropover가 설치돼 있을 때만 보인다. 켜면 붙여넣기에
  더해 캡처 파일을 Dropover shelf에도 담는다.
- **Settings…** — 어떤 앱이든 목적지로 고르고 붙여넣기 형식, 목적지 자동 실행,
  포커스 복귀, 스크롤 캡처 OCR, 표시 언어, iPhone 사진 화질과 앱 자체 단축키를
  설정하는 기본 진입점.
- **Open Screenshot Folder** — 현재 AIShot 저장 폴더 열기.
- **저장 폴더 변경…** — `--choose-dir`와 같은 폴더 선택창을 열어 고른 폴더를
  AIShot 전용 저장 폴더로 저장.
- **업데이트 확인…** — 새 버전을 바로 확인 ([자동 업데이트](#자동-업데이트)).
- **Quit AIShot** — 이번 세션의 메뉴 호스트 종료. 다음 로그인 때 LaunchAgent가
  다시 시작한다.

메뉴 아이콘이 보이지 않으면 단일 호스트를 직접 시작할 수 있다:

```sh
open -gnb space.techjuicelab.aishot --args --menubar
```

## 지정 앱 — 어디서 찍든 한 곳으로

**AIShot 메뉴 막대 → Settings…**를 연다. Claude, Antigravity, ChatGPT,
Codex, Gemini, Muse (Meta) 같은 프리셋을 고르거나
**Choose Other…**로 설치된 어떤 `.app`이든 선택할 수 있다. 목적지를 지정하면
**어떤 앱이 최전면이었는지와 무관하게 일반·스크롤 스크린샷과 iPhone 사진이 그곳으로 간다**.
전용 **스크린샷 텍스트 복사…** 모드는 항상 텍스트만 클립보드에 복사한다.

### 터미널 안의 CLI 에이전트

목적지 목록에는 터미널 구역이 따로 있다 — Ghostty, iTerm2, Terminal, WezTerm,
kitty, Warp. 여기서 실제로 겨냥하는 것은 그 안에서 돌고 있는 에이전트다.
**Claude Code, Codex CLI, Gemini CLI는 모두 프롬프트에 적힌 파일 경로로 이미지를
읽는데**, 경로 모드가 붙여넣는 것이 정확히 그것이다. Ghostty를 목적지로 지정해
두면 브라우저든 Figma든 어디서 찍어도 Ghostty로 전환한 뒤 에이전트의 프롬프트
줄에 경로가 떨어진다.

CLI 에이전트에는 자기 번들 ID가 없으므로 주소 역할은 터미널이 한다. AIShot은
창·탭·스플릿을 고르지 않는다 — 터미널을 활성화하면 마지막으로 작업하던 화면이
돌아오고 붙여넣기는 거기로 간다. 에이전트를 여러 개 띄워 뒀다면 원하는 쪽으로
먼저 전환하거나, 목적지를 **Automatic**으로 두고 그 터미널을 앞에 둔 채 찍으면
된다.

기본값은 경로만 넣고 커서를 그 뒤에 남기는 것이라, 질문을 이어 쓴 뒤 함께 보낼
수 있다. 바로 넘기고 싶으면 설정에서 **터미널에 경로를 붙여넣은 뒤 Enter로
바로 보내기**를 켠다. 경로 모드의 터미널에만 적용된다 — VS Code 같은 편집기에서
Enter는 그냥 파일 안의 줄바꿈이기 때문이다.

### Dropover shelf

[Dropover](https://dropoverapp.com)는 파일을 화면에 떠 있는 shelf에 모아 두는 앱이다.
붙여넣을 입력창이 없으므로 AIShot은 캡처 **파일**을 Dropover에 넘긴다. Dropover를
앞으로 가져오지 않아 지금 쓰던 앱의 포커스는 그대로다.

- **shelf에만 담기** — 목적지 목록 맨 아래 **Shelf** 구역의 **Dropover shelf**를
  고른다. 어디서 찍든 캡처는 shelf로만 가고, 붙여넣기는 하지 않으며 **클립보드도
  건드리지 않는다** — 여러 장을 모아 두었다가 나중에 끌어다 쓰는 동안 마지막으로
  복사한 내용을 잃지 않는다.
- **붙여넣고 shelf에도 담기** — 설정 또는 메뉴 막대에서 **Dropover shelf에도
  넣기**를 켠다. 평소처럼 목적지에 붙여넣은 뒤 같은 파일을 shelf에도 담는다.
  붙여넣기 대신 클립보드 복사로 끝난 경우에도 shelf에는 들어간다.

캡처마다 새 shelf를 열지, 화면에 떠 있는 shelf에 이어서 쌓을지는 Dropover의
**Settings → Shelf → Adding Files Behavior**가 정한다. 기본값은 **Show in New
Shelf**이고, **Add to Visible Shelf**로 바꾸면 연속으로 찍은 캡처가 한 shelf에
모인다. 텍스트 복사(<kbd>⌘⇧1</kbd>)는 이 설정과 무관하게 텍스트만 클립보드에 복사한다.

같은 설정창에서 다음 항목도 고를 수 있다:

- **Paste as**: **Automatic**은 알려진 터미널·IDE 목적지에는 파일 경로를,
  그 외 목적지에는 PNG를 쓴다. **PNG image** 또는 **File path**로 형식을
  고정할 수도 있으며 목적지가 Automatic일 때도 이 설정이 적용된다.
- **Open the destination app when it is not running**: 기본으로 켜져 있다.
  지정 앱이 꺼져 있으면 AIShot이 실행하고 최전면으로 가져와 붙여넣는다.
  앱을 실행하거나 활성화하지 못하면 ⌘V를 보내지 않고 캡처를 클립보드에
  남긴다(PNG 파일 저장은 항상 완료됨).
- **Return to the previous app after pasting**: 기본으로 꺼져 있어 붙여넣은 뒤
  지정 앱에 포커스가 남고, 바로 프롬프트를 입력할 수 있다.
- 목적지의 **Automatic (frontmost app)**: 기존 최전면 라우팅을
  그대로 유지한다. Paste as도 **Automatic**일 때 알려진 터미널·IDE에는 경로,
  알려진 AI 앱·브라우저에는 PNG를 보내고, 지원하지 않는 앱에서는 클립보드
  복사만 한다.

### 고급: CLI와 `defaults`

일반적인 설정은 메뉴 막대를 쓰면 된다. 스크립트나 dotfiles에서는 같은 설정창과
값을 CLI로도 열거나 지정할 수 있다:

```sh
# 메뉴 없이 같은 설정창 열기
open -nb space.techjuicelab.aishot --args --settings

# 목적지 지정
defaults write space.techjuicelab.aishot targetApp claude

# auto | image | path
defaults write space.techjuicelab.aishot targetPasteMode image

# 선택: 꺼진 목적지를 실행하지 않기, 붙여넣은 뒤 원래 앱으로 돌아오기
defaults write space.techjuicelab.aishot autoLaunchTarget -bool false
defaults write space.techjuicelab.aishot returnFocus -bool true

# 선택: 터미널에 경로를 붙여넣은 뒤 Enter를 눌러 CLI 에이전트에 바로 넘기기
defaults write space.techjuicelab.aishot pasteSubmit -bool true

# 선택: 붙여넣은 뒤 캡처 파일을 Dropover shelf에도 담기
defaults write space.techjuicelab.aishot dropoverAlso -bool true

# Dropover shelf에만 담기 (붙여넣기·클립보드 없음)
defaults write space.techjuicelab.aishot targetApp dropover

# 목적지를 Automatic으로 복원
defaults delete space.techjuicelab.aishot targetApp
```

목적지 별칭: `claude` · `codex` · `chatgpt` · `gemini` · `muse` · `antigravity` ·
`antigravity-ide` · `cursor` · `vscode` · `safari` · `chrome` · `ghostty` ·
`iterm` · `terminal` · `wezterm` · `kitty` · `warp` · `dropover`. 그 외 앱은
선택창에서 고르거나 번들 ID로 지정한다
(`osascript -e 'id of app "SomeApp"'`).

포커스와 무관하게 이번 실행만 특정 앱으로 보내는 핫키도 만들 수 있다.
`--target`은 이번 실행에만 적용되고 저장된 목적지보다 우선한다:

```sh
open -gnb space.techjuicelab.aishot --args --target codex
```

Muse로 보내려면 목적지 메뉴나 설정에서 **Muse**를 고르거나 `--target muse`를
사용한다. 목적지가 Automatic이면 Muse가 최전면일 때 PNG 이미지를 붙여넣는다.
Muse는 입력창에 포커스가 없으면 ⌘V를 무시하는데, 답변을 읽거나 대화를 옮긴
뒤에는 포커스가 빠져 있는 경우가 많다. 그래서 AIShot은 붙여넣기 전에 Muse
입력창의 텍스트 줄을 클릭하고(**+**·전송 버튼은 누르지 않음) 마우스 포인터를
원래 위치로 되돌린다.

현재 설정으로 어떻게 동작할지는 `--self-test`로 미리 확인할 수 있다.

## 설치

macOS 14 이상 (Apple Silicon / Intel).

**다운로드** — 툴체인도, 빌드도 필요 없다:

1. 최신 릴리스에서
   [**AIShot.dmg**](https://github.com/techjuicelab/aishot/releases/latest/download/AIShot.dmg)를
   받는다.
2. `AIShot.app`을 `/Applications`로 드래그한다.
3. 한 번 실행한다. AIShot이 스스로 메뉴 막대 LaunchAgent를 설치하고 그 사실을
   알린다. 아이콘이 메뉴 막대에 나타나고, 이후 로그인 때마다 다시 뜬다.

공증(notarize)되지 않은 앱이라 브라우저로 받은 파일에는 격리 플래그가 붙고 첫
실행이 거부된다. 시스템 설정 → 개인정보 보호 및 보안 → **그래도 열기**로
승인하거나(macOS 15부터는 우클릭 → 열기 우회가 더 이상 통하지 않는다), 실행 전에
플래그를 지운다:

```sh
xattr -dr com.apple.quarantine /Applications/AIShot.app
```

**소스에서 빌드** (Xcode Command Line Tools 필요):

```sh
git clone https://github.com/techjuicelab/aishot.git
cd aishot && ./build.sh   # 빌드·서명·설치 후 메뉴 막대 호스트 시작
```

두 경로의 결과는 같다. 같은 설치기를 쓰기 때문이다 — `build.sh`는 번들을
빌드·서명한 뒤 `AIShot --install`을 호출하고, 이는 DMG에서 드래그해 온 복사본이
첫 실행 때 스스로 실행하는 것과 같은 코드다. 이 설치기는 `/Applications`에
등록된 복사본을 하나만 남기고,
`~/Library/LaunchAgents/space.techjuicelab.aishot.menubar.plist`를 만든 뒤 메뉴
호스트를 즉시 시작한다. 실제 캡처는 계속 별도의 일회성 프로세스로 실행된다.
`/Applications`는 관리자 계정에 쓰기 권한이 있어 sudo가 필요 없다. 잠긴 관리형
Mac이면 `~/Applications`로 물러나며, 설치 위치는
`AISHOT_INSTALL_DIR=~/Applications`로 지정할 수도 있다. 어느 쪽이든 다른 위치에
남은 이전 설치본은 자동으로 제거된다 — 같은 번들 ID의 앱이 두 곳에 있으면
`open -a`, TCC 신원, 메뉴 막대 항목이 모두 모호해진다.

그 밖의 위치에서 실행된 복사본 — 마운트된 DMG 안, `~/Downloads` — 은 다른 일을
하기 전에 스스로 설치 위치로 옮겨 간다. LaunchAgent는 볼륨을 꺼낸 뒤에도 남아
있는 번들만 가리킬 수 있기 때문이다. 새 복사본은 기존 앱 옆에 먼저 만든 뒤에야
교체하므로, 복사가 실패해도 앱이 사라지지 않는다. macOS가 임시 위치(App
Translocation)에서 실행한 복사본은 실제 경로로 인식해, 자기 자신 위에 다시
설치하지 않는다.

**기존 설치본에서 올라오는 경우**: 번들 ID가 `com.techjuicelab.aishot`에서
`space.techjuicelab.aishot`으로 바뀌었다. macOS가 옛 ID를 붙잡아 메뉴 막대
아이콘을 만들어놓고도 배치하지 않는 상태에 빠질 수 있고, 재부팅이나
LaunchServices 재등록으로 풀리지 않기 때문이다. 저장된 설정은 첫 실행 때
새 도메인으로 자동 이전되고 옛 LaunchAgent는 설치기가 정리한다. 다만
macOS에게는 새 앱이므로 **화면 기록·손쉬운 사용 권한은 한 번 다시 허용**해야
한다.

## 자동 업데이트

1.4부터 AIShot은 [Sparkle](https://sparkle-project.org)로 스스로 업데이트한다.
메뉴 막대 호스트가 하루에 한 번 새 버전을 확인하고, 있으면 알려준 뒤 설치한다.
직접 확인하려면 메뉴 막대 → **업데이트 확인…**.

내려받은 업데이트는 EdDSA 서명으로 검증한 뒤에만 설치된다. 서명이 맞지 않으면
설치되지 않으므로, 배포 경로가 오염되더라도 임의의 코드가 설치되지는 않는다.
검증에 쓰이는 공개키는 앱 번들에 들어 있다.

**소스에서 빌드해 쓰고 있었다면**, 첫 자동 업데이트에서 서명 신원이 로컬
ad-hoc에서 배포용 인증서로 바뀐다. macOS는 권한을 서명 신원에 묶어두므로
**화면 기록·손쉬운 사용 권한을 한 번 다시 허용**해야 한다. 그 다음부터는
인증서가 고정이라 업데이트해도 다시 묻지 않는다.

업데이트를 원하지 않으면 끌 수 있다:

```sh
defaults write space.techjuicelab.aishot SUEnableAutomaticChecks -bool false
```

## 단축키

AIShot이 메뉴 막대에서 실행 중이면 앱 자체 단축키가 동작한다. Karabiner나 별도
런처를 설치할 필요가 없다.

| 기능 | 기본 단축키 |
|---|---|
| 일반 스크린샷 | <kbd>⌘⇧2</kbd> |
| 스크롤 스크린샷 | <kbd>⌘⇧8</kbd> |
| 스크린샷 텍스트 복사 | <kbd>⌘⇧1</kbd> |
| iPhone으로 사진 찍기 | <kbd>⌘⇧9</kbd> |

**메뉴 막대 → 설정… → 단축키** 탭에서 원하는 행의 버튼을 누르고 새 조합을 입력한다.
<kbd>Esc</kbd>는 입력 취소, 보조 키 없는 <kbd>Delete</kbd>는 해당 단축키를 **없음**으로
설정한다. **기본값 복원**은 모든 단축키를 기본 조합으로 되돌린다. **저장**을 눌러야 적용되며,
**취소**하면 기존 설정을 유지한다. 중복 조합이나 macOS·다른 앱과의 충돌은 원인 행을
표시하고 저장을 막는다.

macOS가 캡처 등에 사용하는 <kbd>⌘⇧3</kbd>~<kbd>⌘⇧7</kbd>을 피해 기본 스크롤
단축키는 <kbd>⌘⇧8</kbd>을 사용한다. 앱 자체 단축키를 등록할 수 있으면 설치 시 기존
AIShot 기본 <kbd>⌘⇧1</kbd>/<kbd>⌘⇧2</kbd>/<kbd>⌘⇧6</kbd> Karabiner 규칙을
백업한 뒤 해제해 중복 실행을 막는다. 백업은
`~/Library/Application Support/AIShot/Backups/`에 저장한다.
다른 앱의 규칙과 사용자가 바꾼 조합은 유지한다. TextShot 등에서 <kbd>⌘⇧1</kbd>을
쓰고 있다면 앱 중 하나의 단축키를 바꾸거나 해제한다.

Alfred·Raycast·단축어·Karabiner를 계속 쓰고 싶다면 다음 명령을 선택해서 연결할 수 있다.
같은 조합을 외부 런처에 등록할 때는 AIShot의 해당 단축키를 **없음**으로 설정한다.

```sh
open -gnb space.techjuicelab.aishot --args --capture
open -gnb space.techjuicelab.aishot --args --scroll
open -gnb space.techjuicelab.aishot --args --ocr
open -gnb space.techjuicelab.aishot --args --iphone-photo
```

인자 없이 실행하면, 메뉴 막대 호스트가 떠 있지 않을 때는 호스트를 시작하고
(Finder·Spotlight에서 앱을 열 때, 권한 프롬프트의 "종료 후 다시 열기" 뒤 재실행),
떠 있을 때는 기존처럼 일회성 일반 캡처를 시작한다. 단, 호스트가 이미 떠 있는데
macOS가 로그인 항목(System Settings → General → Login Items → Open at Login)으로
AIShot을 연 경우에는 아무것도 하지 않는다. 로그인 시 실행은 LaunchAgent가 이미
맡고 있으므로 그 목록에 AIShot을 넣을 필요는 없다.

## 첫 실행 권한 (한 번만)

1. 첫 스크린샷 단축키 → **화면 기록** 프롬프트가 뜨고 앱은 캡처 없이 종료
   (시스템 설정 → 개인정보 보호 및 보안 → 화면 및 시스템 오디오 기록 → AIShot 허용).
2. 다시 단축키 → 캡처 UI. 저장 시점에 스크린샷 폴더(iCloud Drive/데스크탑)에 대한
   **파일 및 폴더** 프롬프트가 나올 수 있다 — 거부하면 저장이 안 되니 허용.
3. 자동 붙여넣기를 사용하는 첫 캡처 완료 후 → **손쉬운 사용** 프롬프트(자동 ⌘V용). 허용 전에는 클립보드
   복사까지만 동작하고, 허용한 다음 샷부터 자동 붙여넣기.

전용 `--ocr` 모드는 텍스트를 복사하기만 하고 <kbd>⌘V</kbd>를 보내지 않으므로
손쉬운 사용 권한이 필요 없다.

**서명과 권한 유지**: `build.sh`는 키체인에 유효한 코드 서명 ID
`TechJuice Local Code Signing`이 있으면 자동으로 사용한다. 이 인증서의 안정적인
designated requirement 덕분에 이후 재빌드에서도 화면 기록·손쉬운 사용 권한이
유지되며, 스크립트의 `codesign` 줄을 직접 바꿀 필요가 없다.

해당 인증서가 없으면 애드혹 서명으로 대체되어 업데이트 후 권한을 다시 승인해야
할 수 있다. 설치기는 새 앱과 기존 설치본의 designated requirement를 비교해,
같으면 TCC 권한을 보존하고 서명 ID가 달라졌을 때만
`tccutil reset All space.techjuicelab.aishot`을 실행한다. 이 경우 다음 캡처에서
권한을 깔끔하게 다시 요청한다.

## 플래그

```sh
open -gnb space.techjuicelab.aishot --args --mode image
```

| 플래그 | 설명 | 기본값 |
|---|---|---|
| `--capture` | 영역 캡처 한 번 실행 후 종료 (호스트가 떠 있을 때 인자 없는 실행의 명시적 별칭) | 인자 없는 기본 동작 |
| `--ocr` | 영역을 골라 PNG를 저장하고 인식한 텍스트만 복사; 목적지·자동 붙여넣기 설정 무시 | — |
| `--scroll` | 창을 골라 스크롤 캡처 (전체 페이지를 한 장으로) | — |
| `--iphone-photo` | 가까운 iPhone 또는 iPad로 촬영하고 JPEG로 저장한 뒤 설정된 목적지로 전달 | — |
| `--window ID` | 선택 UI 없이 지정한 창을 스크롤 캡처 (스크립트용) | — |
| `--list-windows` | `--window`에 넣을 창 ID 목록 출력 | — |
| `--scroll-debug DIR` | 원본 프레임을 전부 DIR에 저장하고 상세 로그 출력 | — |
| `--menubar` | **Quit AIShot** 전까지 단일 상주 메뉴 호스트 실행 | 설치된 LaunchAgent가 사용 |
| `--mode auto\|path\|image` | 자동 감지 대신 붙여넣기 형식 강제 | `auto` |
| `--target 별칭\|번들ID` | 이번 실행은 무조건 이 앱으로 (저장된 목적지보다 우선) | — |
| `--out DIR` | 저장 폴더 (이번 실행만) | 위 저장 폴더 순서 참고 |
| `--choose-dir` | 폴더 선택창을 열어 앱 기본 저장 폴더로 저장 | — |
| `--settings` | 목적지·붙여넣기·자동 실행·포커스·단축키 설정창 열기 | — |
| `--no-paste` | 클립보드 복사까지만, 자동 ⌘V 안 함 | — |
| `--timeout SEC` | 선택 UI 대기 시간 | `300` |
| `--self-test` | 폴더·최전면 앱·권한 상태만 출력하고 종료 | — |
| `--install` | 이 복사본을 설치 위치로 배선 — 설치·LaunchAgent 등록·호스트 시작 후 종료 | `build.sh`와 설치 스크립트가 호출 |
| `--deliver PNG` | 이미 찍은 캡처를 선택 화면 없이 저장·인식·붙여넣기 | 메뉴 막대 호스트가 자체 캡처 뒤 호출 |
| `--warm-ocr` | 텍스트 인식 모델을 미리 컴파일하고 종료(느린 건 macOS 업데이트 직후뿐) | 메뉴 막대 호스트가 시작할 때 호출 |
| `--captured-at UPTIME` | `--deliver`와 함께: 캡처가 끝난 시각(시스템 가동 시간, 초). 붙여넣기 전 대기를 그 시각부터 센다 | 메뉴 막대 호스트가 전달 |
| `--ocr-standby` | 텍스트 인식기를 불러 둔 뒤 표준 입력으로 `UPTIME<탭>PNG`를 받아 그 캡처의 텍스트를 복사. 입력이 먼저 닫히면 종료 | 메뉴 막대 호스트가 텍스트 복사 단축키와 함께 시작 |

## 커스터마이즈

**재빌드 없이** 앱 분류 추가 — AIShot은 실행 시 `defaults` 배열 세 개를 읽는다:

```sh
# 앱의 번들 ID 확인
osascript -e 'id of app "SomeTerm"'

defaults write space.techjuicelab.aishot extraPathApps  -array-add "com.example.someterm"
defaults write space.techjuicelab.aishot extraImageApps -array-add "com.example.chatapp"

# AIShot이 모르는 터미널 — pasteSubmit의 Enter가 여기에도 적용되게 한다
defaults write space.techjuicelab.aishot extraTerminalApps -array-add "com.example.someterm"
```

또는 [`main.swift`](main.swift) 상단의 `pathPasteIDs` / `imagePasteIDs`를
수정하고 `./build.sh` 재실행.

## 제거

```sh
launchctl bootout "gui/$UID/space.techjuicelab.aishot.menubar" 2>/dev/null || true
rm -f ~/Library/LaunchAgents/space.techjuicelab.aishot.menubar.plist
rm -rf /Applications/AIShot.app
tccutil reset All space.techjuicelab.aishot
defaults delete space.techjuicelab.aishot 2>/dev/null
# 외부 런처/Karabiner를 쓰고 있다면 해당 핫키 룰도 제거
```

로그: `/tmp/aishot.log`. 전달한 캡처의 줄 끝에는 걸린 시간이 붙는다 — 예:
`sent path paste (⌘V) to Ghostty (0.52s after the capture)`.

## 라이선스

[MIT](LICENSE) © TechJuiceLab
