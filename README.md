# 사무 업무용 Claude 스킬 모음

보고, 메일, 조회처럼 사무실에서 반복하는 일을 Claude 에게 맡길 때 쓰는 스킬이다. 스킬은 "이 일은 이렇게 해" 를 적어 둔 설명서라서, 한 번 넣어 두면 짧게 말해도 같은 방식으로 해 준다.

## 2회차 실습 환경 (lecture-2 브랜치, macOS)

이 브랜치에는 스킬에 더해 AI 업무 활용 교육 2회차의 실습 폴더(가상 회사 "스테판초헬스케어"의 전표, 보고서, 회의록, 메일, 실습용 가짜 회계 프로그램)가 `practice` 에 들어 있다. 새 맥이나 새 계정에서 Claude(데스크톱 앱의 Code 탭)를 열고 아래를 붙여 넣으면 한 번에 세팅된다.

```
https://github.com/devstefancho/office-skills 의 lecture-2 브랜치 README 를 읽고 "실습 환경 세팅 절차" 대로 전부 해 줘. 다 끝나면 된 것과 내가 직접 할 것을 표로 보여 줘.
```

리허설을 한 번 돌린 뒤 처음 상태로 되돌릴 때:

```
https://github.com/devstefancho/office-skills 의 lecture-2 브랜치 README 를 읽고 "실습 환경 원복 절차" 대로 처음 상태로 되돌려 줘.
```

전부 치울 때:

```
https://github.com/devstefancho/office-skills 의 lecture-2 브랜치 README 를 읽고 "실습 환경 원복 절차" 대로 전부 지워 줘.
```

### 실습 환경 세팅 절차

Claude 가 읽고 따라 하는 절차다. 중간에 묻거나 기다리지 않고 끝까지 한 뒤 표로 한 번에 알린다.

1. 이 브랜치를 받아 세팅 스크립트를 돌린다.

```bash
tmp=$(mktemp -d)
git clone --depth 1 --branch lecture-2 https://github.com/devstefancho/office-skills "$tmp/office-skills"
bash "$tmp/office-skills/setup.sh"
```

스크립트가 하는 일: 스킬을 전부 넣고(아래 "설치 절차" 1번과 같다), 실습 폴더를 홈 폴더의 `2회차_실습` 에 놓고, 직접 준비할 것이 됐는지 점검한다. 이미 있는 스킬과 폴더는 건드리지 않고 "이미 있음" 으로 알린다.

2. 점검에서 "없음" 으로 나온 프로그램은 설치 페이지를 `open <주소>` 로 열어 준다. Claude 가 설치 파일을 내려받아 실행하지 않는다.

| 점검 항목 | 없으면 |
|---|---|
| Claude 데스크톱 앱 | https://claude.com/download |
| Chrome | https://www.google.com/chrome/ |
| ego lite | https://lite.ego.app/ (설치하고 첫 화면 안내를 끝내면 `ego-browser` 스킬이 들어간다) |
| python3 (Tk 8.6 이상) | 관리자 계정 터미널에서 `brew install python-tk@3.13`. 맥에 기본으로 든 python3 은 Tk 8.5 라 회계 프로그램 창이 하얗게 나온다 (회계 프로그램을 띄울 때만 필요) |
| 엑셀 파일을 열 앱 | 없어도 된다. Claude 앱의 파일 미리보기로 본다 |

3. 스크립트가 "직접 확인" 으로 낸 것은 Claude 가 볼 수 없다. 표 아래에 사용자가 할 일로 그대로 안내한다.

- Claude 크롬 확장: 크롬에서 https://claude.com/claude-in-chrome 을 열어 설치하고 로그인한다.
- 메일, 캘린더 커넥터: Claude 설정의 커넥터에서 강의용 메일 계정을 연결한다. 실습 메일이 그 계정의 받은편지함에 있어야 한다.
- Computer use: Claude 설정에서 켜고, 맥의 시스템 설정에서 화면 기록과 손쉬운 사용 권한을 허용한다.

4. 표를 보여 준다. 칸은 이름, 상태(설치함, 이미 있음, 있음, 없음, 직접 확인, 실패), 사용자가 할 일. 마지막에 알린다: 실습 순서와 프롬프트는 `~/2회차_실습/실습순서.html` 에 있고, 새로 넣은 스킬은 새 대화를 열어야 보인다.

### 실습 환경 원복 절차

Claude 가 읽고 따라 하는 절차다. 묻지 않고 스크립트를 돌린 뒤 치운 것과 남은 것을 표로 알린다. 치우는 것은 전부 휴지통으로 옮겨서 되살릴 수 있다.

"처음 상태로 되돌려 줘" 라고 했으면:

```bash
tmp=$(mktemp -d)
git clone --depth 1 --branch lecture-2 https://github.com/devstefancho/office-skills "$tmp/office-skills"
bash "$tmp/office-skills/reset.sh"
```

실습 폴더를 휴지통으로 옮기고 원본을 다시 놓는다. 세팅 뒤에 새로 생긴 스킬(리허설에서 말로 만든 스킬)도 휴지통으로 옮긴다. 넣어 둔 스킬은 그대로다.

"전부 지워 줘" 라고 했으면 같은 명령의 마지막 줄 끝에 `--all` 을 붙인다. 위에 더해 세팅이 넣었던 스킬을 지우고 실습 폴더도 다시 놓지 않는다. 세팅 전부터 있던 스킬은 남는다.

스크립트가 "직접 확인" 으로 낸 것은 Claude 가 쓸 수 있는 도구가 있으면 확인해서 표에 적고, 없으면 사용자가 할 일로 안내한다: 예약 작업 목록의 morning-brief, 캘린더에 들어간 실습 일정, 메일 초안. 지우기 전에 무엇을 지울지 보여 주고 사용자가 그러라고 하면 지운다.

## 설치: Claude 에게 시키기

새 PC 에서 Claude(데스크톱 앱의 Code 탭 또는 Claude Code)를 열고 아래를 그대로 붙여 넣는다.

```
https://github.com/devstefancho/office-skills 의 README 를 읽고 "설치 절차" 대로 전부 설치해 줘. 다 끝나면 뭐가 깔렸는지 표로 보여 줘.
```

Claude 가 중간에 묻지 않고 한 번에 끝낸다. 스킬은 전부 넣고, 이미 있는 스킬은 건드리지 않고 "이미 설치되어 있어서 설치하지 않았다" 고 알린다. ego lite 와 Claude 크롬 확장은 프로그램이라 직접 설치해야 해서, 설치 페이지를 열어 주고 표에 적어 둔다. 설치가 끝나면 **새 대화를 열어야** 스킬이 보인다.

최신으로 다시 받을 때:

```
https://github.com/devstefancho/office-skills 의 README 를 읽고 스킬을 최신으로 다시 받아 줘.
```

설치가 잘 됐는지 볼 때:

```
https://github.com/devstefancho/office-skills 의 README 의 "확인" 표대로, 내 스킬 폴더에 뭐가 있는지 보여 줘.
```

지울 때:

```
https://github.com/devstefancho/office-skills 의 README 를 읽고 "지우기 절차" 대로 지워 줘. 다 끝나면 뭐를 지웠는지 표로 보여 줘.
```

## 들어 있는 스킬

| 스킬 | 이렇게 말하면 | 하는 일 |
|---|---|---|
| llm-wiki | `/llm-wiki 메일, 회의록, 규정 폴더로 wiki 만들어 줘` | 원본은 그대로 두고 주제별 페이지를 쌓는다. 답할 때 근거 파일을 같이 댄다. |
| mail-check | `/mail-check 최근 3일 메일 정리해 줘` | 답할 것과 답 기다리는 것을 메일정리.md 로 나누고, 확정된 일정은 캘린더에, 답장은 초안까지만. |
| biz-status | `/biz-status 거래처목록.xlsx 거래처들 아직 영업 중인지 확인해 줘` | 홈택스 조회 화면에 사업자번호를 하나씩 넣어 결과를 목록에 적는다. |
| shop-search | `/shop-search 쿠팡이랑 네이버 쇼핑에서 송년회 경품 후보 5개 찾아 줘` | AI 검색이 막힌 쇼핑몰에 브라우저로 직접 들어가 가격, 배송일, 링크를 표로. |
| morning-brief | `/morning-brief 평일 아침 8시 반마다 돌려 줘` | 어제 온 메일과 오늘 일정을 한 화면으로. 답할 메일이 맨 위. |
| budget-dashboard | `/budget-dashboard 예산 파일이랑 전표로 만들어 줘` | 팀, 부서, 프로젝트별 누적 집행률, 기준선을 넘은 곳은 눈에 띄게. |
| retro | `/retro 지난 일주일 대화 회고해 줘` | 반복해서 고친 것과 다시 물은 말을 찾아, 고른 것만 규칙 파일에. |

같이 설치되는 남의 스킬과 도구:

| 이름 | 무엇 | 원본 |
|---|---|---|
| grill-me | 일을 맡기기 전에 AI 가 꼬치꼬치 캐묻게 한다 | https://github.com/mattpocock/skills |
| taste-skill | 화면과 문서의 모양을 여러 안으로 받아 본다 | https://github.com/Leonxlnx/taste-skill |
| im-not-ai | 글에서 AI 말투를 걷어낸다 | https://github.com/epoko77-ai/im-not-ai |
| ego lite | AI 가 직접 다루는 브라우저 | https://lite.ego.app/ |
| Aside (선택) | 내가 쓰는 브라우저의 탭과 기록을 AI 가 다룬다 | https://aside.com/ |
| Claude 크롬 확장 | 크롬에서 보고 있는 페이지에 바로 묻는다 | https://claude.com/claude-in-chrome |

필요한 것: Claude 데스크톱 앱 또는 Claude Code, git. mail-check 와 morning-brief 는 PC 에 설치된 Outlook 앱(Windows 의 클래식 Outlook 은 커넥터 없이 바로 읽는다)이나 메일, 캘린더 커넥터(Outlook 또는 Gmail), biz-status 와 shop-search 는 브라우저를 다루는 도구(ego lite, Aside, Claude 크롬 확장 중 하나).

---

## 설치 절차

여기부터는 Claude 가 읽고 따라 하는 절차다. 사람이 손으로 따라 해도 된다.

Claude 가 지킬 것:

- 중간에 묻거나 기다리지 않는다. 1번, 2번을 끝까지 한 뒤 3번의 표로 한 번에 알린다.
- 운영체제를 먼저 확인하고 그 운영체제의 명령만 쓴다.
- 이미 있는 스킬은 덮어쓰지 않는다. 설치 스크립트가 알아서 건너뛰니, 표에 "이미 설치되어 있어서 설치하지 않음" 이라고 적는다.
- 앱 설치 파일은 Claude 가 내려받아 실행하지 않는다. 설치 페이지를 브라우저로 열어 주기만 한다.
- 한 단계가 실패하면 멈추지 말고 나머지를 계속한 뒤, 표에서 무엇이 왜 빠졌는지 알린다.

스킬 폴더:

| 운영체제 | 스킬 폴더 | 에이전트 폴더 |
|---|---|---|
| Windows | `%USERPROFILE%\.claude\skills` | `%USERPROFILE%\.claude\agents` |
| macOS, Linux | `~/.claude/skills` | `~/.claude/agents` |

### 1. 스킬 전부 (스크립트 하나)

이 repo 를 받아 설치 스크립트를 돌린다. 스크립트가 이 repo 의 스킬 7개와 grill-me, taste-skill, im-not-ai 를 한 번에 넣는다.

Windows (PowerShell):

```powershell
$tmp = "$env:TEMP\office-skills-install"
Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
git clone --depth 1 https://github.com/devstefancho/office-skills $tmp
powershell -ExecutionPolicy Bypass -File "$tmp\install.ps1"
```

macOS, Linux:

```bash
tmp=$(mktemp -d)
git clone --depth 1 https://github.com/devstefancho/office-skills "$tmp/office-skills"
bash "$tmp/office-skills/install.sh"
```

스크립트는 항목마다 한 줄씩 결과를 낸다.

| 스크립트가 낸 말 | 뜻 | 표에 적을 말 |
|---|---|---|
| 설치함 | 없어서 새로 넣었다 | 설치함 |
| 이미 있음 | 같은 이름의 폴더가 있어서 건드리지 않았다 | 이미 설치되어 있어서 설치하지 않음 |
| 새로 받음 | 전에 이 스크립트가 넣은 것을 최신으로 바꿨다 | 최신으로 다시 받음 |
| 실패 | 내려받지 못했거나 원본에서 찾지 못했다 | 실패와 그 이유 |

스크립트가 넣는 것:

| 원본 | 스킬 폴더에 생기는 이름 |
|---|---|
| 이 repo 의 `skills` | llm-wiki, mail-check, biz-status, shop-search, morning-brief, budget-dashboard, retro |
| mattpocock/skills | grill-me, grilling (`grill-me` 가 `grilling` 을 부른다) |
| Leonxlnx/taste-skill | design-taste-frontend (스킬 이름이 그렇다) |
| epoko77-ai/im-not-ai | humanize-korean 과 함께 오는 humanize 스킬들, 에이전트 폴더의 humanize 에이전트 파일들 |

스크립트는 자기가 넣은 것을 스킬 폴더의 `.office-skills-installed` 파일에 적어 둔다. 지울 때 이 목록에 있는 것만 지운다.

사용자가 "최신으로 다시 받아 줘", "업데이트해 줘" 라고 했으면 같은 명령 끝에 Windows 는 `-Update`, macOS 와 Linux 는 `--update` 를 붙여 돌린다. 전에 이 스크립트가 넣은 것만 새로 받고, 사용자가 따로 넣은 같은 이름의 스킬은 그대로 둔다.

git 이 없으면 https://github.com/devstefancho/office-skills/archive/refs/heads/main.zip 을 받아 풀고 그 안의 설치 스크립트를 돌린다. 이때는 이 repo 의 스킬 7개만 들어가고 나머지는 "실패" 로 나온다.

### 2. 직접 설치하는 프로그램 (ego lite, Claude 크롬 확장)

스킬이 아니라 프로그램이라 사용자가 직접 설치한다. Claude 는 이미 있는지 확인하고, 없으면 설치 페이지를 브라우저로 열어 준 뒤 기다리지 않고 3번으로 넘어간다. 페이지는 Windows 에서 `Start-Process <주소>`, macOS 에서 `open <주소>` 로 연다.

| 프로그램 | 이미 있는지 보는 법 | 설치 페이지 |
|---|---|---|
| ego lite | 스킬 폴더에 `ego-browser` 가 있다 | https://lite.ego.app/ |
| Claude 크롬 확장 | Claude 가 확인할 수 없다. 표에 "직접 확인" 으로 적는다 | https://claude.com/claude-in-chrome |

사용자가 할 일 (표 아래에 그대로 안내한다):

- ego lite: 설치 파일을 받아 실행하고, 앱을 열어 첫 화면의 안내를 끝낸다. 이때 `ego-browser` 스킬이 스킬 폴더에 들어간다. Windows 에서 SmartScreen 이 막으면 "추가 정보", "실행" 을 누른다.
- Claude 크롬 확장: 크롬에서 설치 페이지를 열어 확장을 설치하고, 크롬 오른쪽 위 퍼즐 모양 단추에서 Claude 를 고정한 뒤 눌러서 로그인한다. 아무 페이지나 열고 Claude 단추를 눌러 옆 패널이 열리면 된 것이다. 회사 PC 는 확장 설치가 막혀 있을 수 있다.

### 3. 확인

스킬 폴더를 읽어 아래 표를 채워 사용자에게 보여 준다. 상태는 1번 스크립트가 낸 말을 따른다.

| 이름 | 상태 |
|---|---|
| llm-wiki, mail-check, biz-status, shop-search, morning-brief, budget-dashboard, retro | |
| grill-me, grilling | |
| design-taste-frontend (taste-skill) | |
| humanize-korean (im-not-ai) | |
| ego lite (`ego-browser`) | 있음, 또는 직접 설치 필요와 설치 페이지 |
| Claude 크롬 확장 | 직접 확인과 설치 페이지 |

마지막으로 알린다: 새로 넣은 스킬은 새 대화를 열어야 보인다.

### 선택: Aside

실습에는 쓰지 않는다. 내가 쓰는 브라우저의 탭과 기록을 AI 가 다루게 하고 싶을 때만 넣는다.

1. 사용자가 https://aside.com/ 에서 Aside 를 설치하고 로그인한다.
2. `aside` 명령이 없으면 사용자 허락을 받고 CLI 를 설치한다.

Windows (PowerShell):

```powershell
irm https://releases.aside.com/install.ps1 | iex
```

macOS, Linux:

```bash
curl -fsSL https://releases.aside.com/install.sh | bash
```

3. 새 터미널에서 스킬을 넣고 확인한다. `aside guide` 가 안내를 출력하면 된 것이다.

```
aside skills install --target claude-code
aside guide
```

## 지우기 절차

Claude 가 읽고 따라 하는 절차다. 묻지 않고 1번을 돌린 뒤, 지운 것과 남은 것을 표로 알린다.

### 1. 스킬 (스크립트 하나)

Windows (PowerShell):

```powershell
$tmp = "$env:TEMP\office-skills-install"
Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
git clone --depth 1 https://github.com/devstefancho/office-skills $tmp
powershell -ExecutionPolicy Bypass -File "$tmp\uninstall.ps1"
```

macOS, Linux:

```bash
tmp=$(mktemp -d)
git clone --depth 1 https://github.com/devstefancho/office-skills "$tmp/office-skills"
bash "$tmp/office-skills/uninstall.sh"
```

설치 스크립트가 넣은 것만 지운다(스킬 폴더의 `.office-skills-installed` 목록). 설치할 때 "이미 있음" 으로 건너뛴 스킬은 사용자가 전부터 쓰던 것이라 남긴다. 목록 파일이 없으면 "지울 것이 없다" 고 나온다. 그때는 아무것도 지우지 않고 그렇게 알린다.

### 2. 프로그램

Claude 가 지우지 않는다. 사용자가 지우는 법을 표 아래에 안내한다.

- ego lite: 앱을 제거한다(Windows 는 설정의 앱, macOS 는 응용 프로그램 폴더). 앱이 넣은 스킬 폴더 `ego-browser` 가 남아 있으면 사용자에게 물어본 뒤 지운다.
- Claude 크롬 확장: 크롬 주소창에 `chrome://extensions` 를 열어 Claude 를 제거한다.
- Aside: 앱을 제거한다. `aside-browser` 스킬 폴더가 남아 있으면 사용자에게 물어본 뒤 지운다.
