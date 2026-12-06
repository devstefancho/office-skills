# 사무 업무용 Claude 스킬 모음

보고, 메일, 조회처럼 사무실에서 반복하는 일을 Claude 에게 맡길 때 쓰는 스킬이다. 스킬은 "이 일은 이렇게 해" 를 적어 둔 설명서라서, 한 번 넣어 두면 짧게 말해도 같은 방식으로 해 준다.

## 설치: Claude 에게 시키기

새 PC 에서 Claude(데스크톱 앱의 Code 탭 또는 Claude Code)를 열고 아래를 그대로 붙여 넣는다.

```
https://github.com/devstefancho/office-skills 의 README 를 읽고 "설치 절차" 대로 전부 설치해 줘. 다 끝나면 뭐가 깔렸는지 표로 보여 줘.
```

Claude 가 스킬을 받아 넣고, ego lite, Aside, Claude 크롬 확장은 직접 설치해야 해서 내려받는 곳을 알려 준 뒤 기다린다. 설치가 끝나면 **새 대화를 열어야** 스킬이 보인다.

일부만 설치하고 싶을 때:

```
https://github.com/devstefancho/office-skills 의 README 를 읽고 이 repo 의 스킬 7개만 설치해 줘.
```

```
https://github.com/devstefancho/office-skills 의 README 를 읽고 ego lite, Aside, Claude 크롬 확장 설치를 도와줘.
```

설치가 잘 됐는지 볼 때:

```
https://github.com/devstefancho/office-skills 의 README 맨 아래 "확인" 표대로, 내 스킬 폴더에 뭐가 있는지 보여 줘.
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
| Aside | 내가 쓰는 브라우저의 탭과 기록을 AI 가 다룬다 | https://aside.com/ |
| Claude 크롬 확장 | 크롬에서 보고 있는 페이지에 바로 묻는다 | https://claude.com/claude-in-chrome |

필요한 것: Claude 데스크톱 앱 또는 Claude Code, git. mail-check 와 morning-brief 는 PC 에 설치된 Outlook 앱(Windows 의 클래식 Outlook 은 커넥터 없이 바로 읽는다)이나 메일, 캘린더 커넥터(Outlook 또는 Gmail), biz-status 와 shop-search 는 브라우저를 다루는 도구(ego lite, Aside, Claude 크롬 확장 중 하나).

---

## 설치 절차

여기부터는 Claude 가 읽고 따라 하는 절차다. 사람이 손으로 따라 해도 된다.

Claude 가 지킬 것:

- 운영체제를 먼저 확인하고 그 운영체제의 명령만 쓴다.
- 스킬 폴더에 같은 이름의 폴더가 이미 있으면 덮어쓰기 전에 사용자에게 묻는다.
- 앱 설치 파일은 Claude 가 내려받아 실행하지 않는다. 주소를 알려 주고 사용자가 설치를 끝냈다고 말할 때까지 기다린다.
- 한 단계가 실패하면 멈추지 말고 나머지를 계속한 뒤, 끝에 「확인」 표에서 무엇이 왜 빠졌는지 알린다.

스킬 폴더:

| 운영체제 | 스킬 폴더 | 에이전트 폴더 |
|---|---|---|
| Windows | `%USERPROFILE%\.claude\skills` | `%USERPROFILE%\.claude\agents` |
| macOS, Linux | `~/.claude/skills` | `~/.claude/agents` |

### 1. 이 repo 의 스킬 7개

Windows (PowerShell):

```powershell
$skills = "$env:USERPROFILE\.claude\skills"
$tmp = "$env:TEMP\office-skills-install"
New-Item -ItemType Directory -Force $skills | Out-Null
Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
git clone --depth 1 https://github.com/devstefancho/office-skills "$tmp\office-skills"
Copy-Item -Recurse -Force "$tmp\office-skills\skills\*" $skills
```

macOS, Linux:

```bash
mkdir -p ~/.claude/skills
tmp=$(mktemp -d)
git clone --depth 1 https://github.com/devstefancho/office-skills "$tmp/office-skills"
cp -R "$tmp/office-skills/skills/." ~/.claude/skills/
```

git 이 없으면 https://github.com/devstefancho/office-skills/archive/refs/heads/main.zip 을 받아 풀고 `skills` 아래 폴더 일곱 개를 스킬 폴더로 복사한다.

사용자가 "최신으로 다시 받아 줘", "업데이트해 줘" 라고 했으면 이 1번만 다시 하고, 일곱 개 폴더는 묻지 않고 덮어쓴다. 끝나면 폴더마다 바뀐 파일 수를 알린다.

### 2. grill-me (mattpocock/skills)

`grill-me` 는 `grilling` 을 부르므로 두 폴더를 다 넣는다.

Windows (PowerShell):

```powershell
git clone --depth 1 https://github.com/mattpocock/skills "$tmp\mp"
Copy-Item -Recurse -Force "$tmp\mp\skills\productivity\grill-me" $skills
Copy-Item -Recurse -Force "$tmp\mp\skills\productivity\grilling" $skills
```

macOS, Linux:

```bash
git clone --depth 1 https://github.com/mattpocock/skills "$tmp/mp"
cp -R "$tmp/mp/skills/productivity/grill-me" "$tmp/mp/skills/productivity/grilling" ~/.claude/skills/
```

### 3. taste-skill (Leonxlnx/taste-skill)

원본의 `skills/taste-skill` 폴더를 `design-taste-frontend` 라는 이름으로 넣는다(스킬 이름이 그렇다).

Windows (PowerShell):

```powershell
git clone --depth 1 https://github.com/Leonxlnx/taste-skill "$tmp\taste"
Copy-Item -Recurse -Force "$tmp\taste\skills\taste-skill" "$skills\design-taste-frontend"
```

macOS, Linux:

```bash
git clone --depth 1 https://github.com/Leonxlnx/taste-skill "$tmp/taste"
cp -R "$tmp/taste/skills/taste-skill" ~/.claude/skills/design-taste-frontend
```

### 4. im-not-ai (epoko77-ai/im-not-ai)

Claude Code 의 플러그인 명령을 쓸 수 있으면 사용자에게 아래 두 줄을 입력창에 치게 한다.

```
/plugin marketplace add epoko77-ai/im-not-ai
/plugin install humanize-korean@im-not-ai
```

플러그인 명령을 못 쓰면 직접 넣는다. 스킬은 스킬 폴더로, 에이전트 파일은 에이전트 폴더로.

Windows (PowerShell):

```powershell
git clone --depth 1 https://github.com/epoko77-ai/im-not-ai "$tmp\imnotai"
Copy-Item -Recurse -Force "$tmp\imnotai\skills\*" $skills
New-Item -ItemType Directory -Force "$env:USERPROFILE\.claude\agents" | Out-Null
Copy-Item -Force "$tmp\imnotai\agents\*.md" "$env:USERPROFILE\.claude\agents"
```

macOS, Linux:

```bash
git clone --depth 1 https://github.com/epoko77-ai/im-not-ai "$tmp/imnotai"
cp -R "$tmp/imnotai/skills/." ~/.claude/skills/
mkdir -p ~/.claude/agents && cp "$tmp/imnotai"/agents/*.md ~/.claude/agents/
```

### 5. ego lite (앱을 깔면 스킬이 같이 깔린다)

1. 사용자가 https://lite.ego.app/ 에서 설치 파일을 받아 실행한다. Windows 에서 SmartScreen 이 막으면 "추가 정보", "실행" 을 누른다.
2. 사용자가 앱을 열고 첫 화면의 안내(onboarding)를 끝낸다. 이때 `ego-browser` 명령이 등록되고 `ego-browser` 스킬이 스킬 폴더에 들어간다.
3. **새 터미널**에서 확인한다(이미 열려 있던 터미널은 명령을 못 찾는다).

```
ego-browser skill
```

사용 안내가 출력되면 된 것이다. 스킬 폴더에 `ego-browser` 가 없으면 스킬만 따로 넣는다.

```
npx skills add citrolabs/ego-lite
```

### 6. Aside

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

3. 새 터미널에서 스킬을 넣고 확인한다.

```
aside skills install --target claude-code
aside guide
```

`aside guide` 가 안내를 출력하면 된 것이다.

### 7. Claude 크롬 확장 (Claude in Chrome)

스킬이 아니라 크롬에 넣는 확장 프로그램이다. 보고 있는 페이지에 대해 옆 패널에서 바로 물을 때 쓴다.

1. 사용자가 크롬에서 https://claude.com/claude-in-chrome 을 열어 확장을 설치한다.
2. 크롬 오른쪽 위 퍼즐 모양 단추에서 Claude 를 고정하고, 눌러서 Claude 계정으로 로그인한다.
3. 아무 페이지나 열고 Claude 단추를 눌러 옆 패널이 열리면 된 것이다.

회사 PC 는 확장 설치가 막혀 있을 수 있다. 막혀 있으면 그렇다고 「확인」 표에 적는다.

### 8. 확인

스킬 폴더를 읽어 아래 표를 채워 사용자에게 보여 준다. 없는 것은 왜 없는지 한 줄로 적는다.

| 스킬 폴더 이름 | 있음 |
|---|---|
| llm-wiki, mail-check, biz-status, shop-search, morning-brief, budget-dashboard, retro | |
| grill-me, grilling | |
| design-taste-frontend | |
| humanize-korean | |
| ego-browser | |
| aside-browser | |

스킬 폴더 밖의 것도 사용자에게 물어 적는다: Claude 크롬 확장을 설치하고 로그인했는지.

마지막으로 알린다: 새로 넣은 스킬은 새 대화를 열어야 보인다.

## 지우기

스킬 폴더에서 해당 이름의 폴더를 지우면 된다. ego lite 와 Aside 는 각 앱을 제거한다.
