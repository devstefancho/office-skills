# 사무 업무용 Claude 스킬 모음

보고, 메일, 조회처럼 사무실에서 반복하는 일을 Claude 에게 맡길 때 쓰는 스킬이다. 스킬은 "이 일은 이렇게 해" 를 적어 둔 설명서라서, 한 번 넣어 두면 짧게 말해도 같은 방식으로 해 준다.

## 설치

Claude 에 아래 한 줄을 넣는다.

```
https://github.com/devstefancho/office-skills 의 INSTALL.md 를 읽고 그대로 설치해 줘. 다 끝나면 뭐가 깔렸는지 표로 보여 줘.
```

ego lite 와 Aside 는 앱이라서 직접 내려받아 설치해야 한다. Claude 가 어디서 받는지 알려 주고 기다린다. 설치가 끝나면 새 대화를 연다.

## 들어 있는 스킬

| 스킬 | 이렇게 말하면 | 하는 일 |
|---|---|---|
| llm-wiki | "메일, 회의록, 규정 폴더로 자료실 만들어 줘" / "송년회 잔금은 언제까지 처리해야 해?" | 원본은 그대로 두고 주제별 페이지를 쌓는다. 답할 때 근거 파일을 같이 댄다. |
| mail-check | "메일 체크해 보자" | 답할 것과 답 기다리는 것을 메일정리.md 로 나누고, 확정된 일정은 캘린더에, 답장은 초안까지만. |
| biz-status | "거래처목록.xlsx 거래처들 아직 영업 중인지 확인해 줘" | 홈택스 조회 화면에 사업자번호를 하나씩 넣어 결과를 엑셀에 적는다. |
| shop-search | "쿠팡이랑 네이버 쇼핑에서 송년회 경품 후보 5개 찾아 줘" | AI 검색이 막힌 쇼핑몰에 브라우저로 직접 들어가 가격, 배송일, 링크를 표로. |
| morning-brief | "평일 아침 8시 반마다 아침 브리핑 해 줘" | 어제 온 메일과 오늘 일정을 한 화면으로. 답할 메일이 맨 위. |
| budget-dashboard | "예산 파일이랑 전표로 팀별 집행률 대시보드 만들어 줘" | 팀별 누적 집행률, 기준선을 넘은 팀은 눈에 띄게. |
| retro | "지난 일주일 대화 회고해 줘" | 반복해서 고친 것과 다시 물은 말을 찾아, 고른 것만 규칙 파일에. |

## 같이 설치되는 것 (남이 만든 스킬과 도구)

INSTALL.md 가 각 원본에서 받아 온다.

| 이름 | 무엇 | 원본 |
|---|---|---|
| grill-me | 일을 맡기기 전에 AI 가 꼬치꼬치 캐묻게 한다 | https://github.com/mattpocock/skills |
| taste-skill | 화면과 문서의 모양을 여러 안으로 받아 본다 | https://github.com/Leonxlnx/taste-skill |
| im-not-ai | 글에서 AI 말투를 걷어낸다 | https://github.com/epoko77-ai/im-not-ai |
| ego lite | AI 가 직접 다루는 브라우저. 앱을 깔면 ego-browser 스킬이 같이 깔린다 | https://lite.ego.app/ |
| Aside | 내가 쓰는 브라우저의 탭과 기록을 AI 가 다룬다. `aside skills install` 로 스킬을 넣는다 | https://aside.com/ |

## 필요한 것

- Claude 데스크톱 앱 또는 Claude Code
- mail-check, morning-brief: 메일과 캘린더 연결(Outlook 또는 Gmail)
- biz-status, shop-search: ego lite
