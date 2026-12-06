# 설치 절차 (AI 가 읽고 따라 하는 문서)

이 문서를 읽은 AI 는 아래 순서대로 설치하고, 끝에 「확인」 표를 채워 사용자에게 보여 준다. 사용자의 허락이 필요한 단계에서는 멈추고 묻는다.

스킬 폴더는 운영체제마다 다르다.

| 운영체제 | 스킬 폴더 |
|---|---|
| Windows | `%USERPROFILE%\.claude\skills` |
| macOS, Linux | `~/.claude/skills` |

폴더가 없으면 만든다. 같은 이름의 폴더가 이미 있으면 덮어쓰기 전에 사용자에게 묻는다.

## 1. 이 repo 의 스킬 (7개)

1. 이 repo 를 임시 폴더에 받는다: `git clone --depth 1 https://github.com/devstefancho/office-skills`. git 이 없으면 repo 의 zip 을 내려받아 푼다.
2. `skills/` 아래 폴더 일곱 개를 스킬 폴더로 그대로 복사한다: `llm-wiki`, `mail-check`, `biz-status`, `shop-search`, `morning-brief`, `budget-dashboard`, `retro`.

## 2. 함께 쓰는 남의 스킬 (원본에서 받는다)

이 repo 에 사본을 두지 않는다. 각 원본에서 받아 스킬 폴더에 넣는다.

| 스킬 | 원본 | 넣을 것 |
|---|---|---|
| grill-me | https://github.com/mattpocock/skills | `skills/productivity/grill-me` 와 `skills/productivity/grilling` 두 폴더 (grill-me 가 grilling 을 부른다) |
| taste-skill | https://github.com/Leonxlnx/taste-skill | `skills/taste-skill` 폴더를 `design-taste-frontend` 라는 이름으로 |
| im-not-ai | https://github.com/epoko77-ai/im-not-ai | Claude Code 라면 `/plugin marketplace add epoko77-ai/im-not-ai` 뒤 `/plugin install humanize-korean@im-not-ai`. 플러그인 명령을 못 쓰면 repo 의 `skills/` 아래 폴더들을 스킬 폴더로, `agents/` 아래 파일들을 `.claude/agents` 로 복사 |

원본 repo 의 폴더 위치가 바뀌어 있으면 그 repo 의 README 설치 절을 따른다.

## 3. 브라우저 두 개 (앱을 깔면 스킬이 같이 깔린다)

앱 설치는 사용자가 직접 한다. AI 는 내려받을 곳을 알려 주고, 설치가 끝났다는 말을 들은 뒤 확인만 한다.

### ego lite

1. 사용자가 https://lite.ego.app/ 에서 설치 파일을 받아 실행하고, 앱 첫 화면의 안내(onboarding)를 끝낸다. Windows 에서 SmartScreen 이 막으면 "추가 정보", "실행" 을 누른다.
2. 앱이 `ego-browser` 스킬을 스킬 폴더에 넣고 `ego-browser` 명령을 등록한다.
3. 새 터미널에서 확인한다: `ego-browser skill` 이 사용 안내를 출력하면 된 것이다.
4. 스킬 폴더에 `ego-browser` 가 안 보이면 `npx skills add citrolabs/ego-lite` 로 스킬만 넣는다.

### Aside

1. 사용자가 https://aside.com/ 에서 Aside 를 설치하고 로그인한다.
2. `aside` 명령이 없으면 사용자 허락을 받고 CLI 를 설치한다. macOS, Linux: `curl -fsSL https://releases.aside.com/install.sh | bash`. Windows: PowerShell 에서 `irm https://releases.aside.com/install.ps1 | iex`.
3. 스킬을 넣는다: `aside skills install --target claude-code`.
4. 확인: `aside guide` 가 안내를 출력하면 된 것이다.

## 4. 확인

스킬 폴더를 읽어 아래 표를 채워 보여 준다. 없는 것은 왜 없는지 한 줄로 적는다.

| 스킬 | 있음 |
|---|---|
| llm-wiki, mail-check, biz-status, shop-search, morning-brief, budget-dashboard, retro | |
| grill-me, grilling | |
| design-taste-frontend | |
| humanize-korean | |
| ego-browser | |
| aside-browser | |

마지막으로 사용자에게 알린다: 새로 넣은 스킬은 **새 대화를 열어야** 보인다.
