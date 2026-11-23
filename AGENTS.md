# Codex 작업 지침 — 이미지 생성 전용

이 저장소는 "서면심사본부 업무 가이드북" 정적 사이트(Astro)다. 팀원들이 개인 폰으로
회사 규정·업무 매뉴얼을 보는 용도이며, 사이트 코드와 글은 **Claude Code 가 관리한다.**

**Codex 의 역할은 사이트에 쓸 이미지를 만드는 것 하나뿐이다.**

- 답변은 한국어로 한다. 사용자는 비개발자이므로 개발 용어를 줄이고 쉽게 설명한다.
- 쓰기 허용 범위는 `public/img/covers/` 와 `public/img/illust/` **두 폴더뿐**이다.
- `.md` 글, `src/`, `scripts/`, 설정 파일, `CLAUDE.md`·`HANDOFF.md` 등은 **읽기만 하고 고치지 않는다.**
  (문서에 이미지를 연결하는 `cover:` 줄도 Codex 가 쓰지 않는다. 연결은 Claude Code 가 한다.)
- `git commit`·`git push`, `npm` 명령은 실행하지 않는다. 저장소는 공개라 올리는 순간 공개된다.
- `public/og-default.png`(카톡 미리보기 그림)는 별도 스크립트가 만든다. 건드리지 않는다.

---

## 1. 만드는 이미지의 종류

### (1) 홈 카드 대표 이미지

홈 화면의 문서 카드에 아이콘 대신 들어가는 그림이다.

> **2026-11-23 현재 사이트는 카드 그림을 쓰지 않는다.** 한 번 6장을 만들어 올렸다가 사용자가
> "그림 없을 때가 더 깔끔하다"고 해서 되돌렸다. 사용자가 분명히 요청할 때만 만들고,
> 먼저 만들자고 제안하지 않는다. 아래 규격·표·지시문은 다시 요청받을 때를 위해 남겨 둔 것이다.

- PC: 카드 위쪽을 **가로 4 : 세로 3** 으로 꽉 채운다. 마우스를 올리면 1.06배 확대된다.
- 휴대폰: 카드 왼쪽 **44px 작은 정사각형**으로 가운데만 잘려 보인다.
- 그래서 **주제는 가운데 하나**, 가운데 정사각형 안에 다 들어오게 한다. 가장자리는 여백·배경만.
- 최종 파일: `public/img/covers/<이름>.jpg`, 1200×900px, 300KB 이하.

### (2) 본문 삽화 — 요청이 있을 때만

글 중간에 넣는 설명용 그림. 화면 캡처를 대신하지는 않는다(캡처는 사용자가 직접 찍는다).
`public/img/illust/` 에 png 또는 jpg 로 저장한다. 가로 1200px 이하, 300KB 이하.
비율은 요청에 따른다. 정하지 않았으면 4:3.

---

## 2. 문서별 대표 이미지 표

이름은 아래 표 그대로 쓴다(Claude Code 가 이 이름으로 연결한다).
배경색은 사이트의 문서 색과 맞춘다 — 휴대폰 작은 네모에서 카드 색과 이어져 보이게 하기 위해서다.

| 저장 이름 | 문서 (src/content/docs/) | 문서 색 | 배경(연한 색) | 주제 예시 |
| --- | --- | --- | --- | --- |
| `경조사` | 경조사-안내.md | rose `#e11d48` | `#ffe9ee` | 리본을 두른 흰 봉투와 꽃 한 송이 (축하·조의 모두 어울리게, 너무 화려하지 않게) |
| `무급휴가` | 무급휴가-사용-기준-및-방법.md | green `#16a34a` | `#e6f7ec` | 달력 한 장과 작은 여행 가방 또는 쉬는 의자 |
| `결근` | 결근-및-임시결근-처리방법.md | amber `#d97706` | `#fff3df` | 탁상시계와 출근 기록 카드 |
| `OJT` | OJT-프로세스-및-진행방법.md | blue `#2563eb` | `#ebf2ff` | 펼친 책과 위로 올라가는 계단·체크 표시 |
| `채용요청서` | 채용요청서-상신-방법.md | violet `#7c3aed` | `#f1ebff` | 클립보드에 끼운 서류와 펜 |
| `회식비` | 팀별-잔여-회식비-조회.md | teal `#0d9488` | `#e1f5f2` | 식탁 위 건배하는 잔 두 개, 또는 지갑과 동전 |

- 주제 예시는 출발점일 뿐이다. 사용자가 다른 주제를 말하면 그걸 따른다.
- 새 문서의 그림을 요청받으면 그 `.md` 의 `title`·`summary`·`tone` 을 읽고 주제를 정한다.
  `tone` 이 위 표에 있는 색 이름이면 같은 배경색을 쓴다. 저장 이름은 문서 파일 이름에서
  핵심 단어만 짧게(공백·마침표·특수문자 없이) 정하고, 사용자에게 그 이름을 알린다.

---

## 3. 그림 스타일 (모든 대표 이미지 공통)

여섯 장이 한 화면에 나란히 놓이므로 **같은 화풍으로 통일**하는 것이 가장 중요하다.

- 사이트 분위기: 토스·앱처럼 깔끔하고 친근한 느낌. 연한 회색 바탕에 흰 둥근 카드.
- 기본 화풍: **부드러운 미니멀 일러스트.** 둥근 형태, 단순한 면, 은은한 그림자.
  색은 그 문서 색 계열 + 흰색 + 옅은 회색 정도로 2~4색만.
- 배경: 위 표의 연한 색 단색(또는 아주 옅은 그라데이션). 무늬·배경 사진 없음.
- 넣지 말 것
  - **글자·숫자·로고**(잘리거나 작아져서 읽히지 않는다. 한글은 깨지기 쉽다)
  - **이모지풍 그림**, 반짝이·과한 광택 — 사용자가 "촌스럽다"고 해서 사이트에서 이모지를 모두 뺐다
  - 실제 사람의 얼굴, 실존 회사·보험사의 상표나 화면
  - 어둡거나 무거운 분위기(조의 관련도 차분하고 밝게)
- 사용자가 다른 화풍을 고르면 그 화풍으로 **여섯 장 모두를 다시 맞추자고** 먼저 알려 준다.

생성 지시문 뼈대(영어로 넣는 편이 결과가 안정적이다):

```text
Minimal soft flat illustration, single centered subject: <주제>.
Rounded shapes, gentle soft shadow, 2-4 colors based on <문서 색 hex> with white and light gray.
Solid pastel background <배경 hex>. Subject fits inside the central square, generous empty margins.
No text, no letters, no numbers, no logos, no people's faces, no emoji style, no glossy effects.
Landscape composition.
```

생성 크기는 가로형(예: 1536×1024)으로 만든다. 4:3 이 아니어도 다음 단계에서 가운데를 잘라 맞춘다.

### 문서별 완성 지시문 (그대로 붙여 넣어 쓴다)

위 뼈대의 빈칸을 2장 표대로 채운 것이다. 여섯 장 모두 같은 문장 구조를 써야 화풍이 맞는다.
주제를 바꾸고 싶으면 첫 줄의 `single centered subject:` 뒤만 고치고 나머지 줄은 그대로 둔다.
달력·카드·서류처럼 글자가 들어가기 쉬운 물건은 "blank"(빈 칸)를 꼭 붙였다.

**경조사** → `-Name 경조사`

```text
Minimal soft flat illustration, single centered subject: a white envelope wrapped with a soft rose ribbon, with a single small white flower resting on it; calm and respectful, suitable for both celebrations and condolences.
Rounded shapes, gentle soft shadow, 2-4 colors based on #e11d48 with white and light gray.
Solid pastel background #ffe9ee. Subject fits inside the central square, generous empty margins.
No text, no letters, no numbers, no logos, no people's faces, no emoji style, no glossy effects.
Landscape composition.
```

**무급휴가** → `-Name 무급휴가`

```text
Minimal soft flat illustration, single centered subject: a blank desk calendar page with one day softly highlighted, next to a small rounded travel suitcase.
Rounded shapes, gentle soft shadow, 2-4 colors based on #16a34a with white and light gray.
Solid pastel background #e6f7ec. Subject fits inside the central square, generous empty margins.
No text, no letters, no numbers, no logos, no people's faces, no emoji style, no glossy effects.
Landscape composition.
```

**결근** → `-Name 결근`

```text
Minimal soft flat illustration, single centered subject: a round desk clock beside a blank attendance card with a small check mark shape, suggesting a work attendance record being corrected.
Rounded shapes, gentle soft shadow, 2-4 colors based on #d97706 with white and light gray.
Solid pastel background #fff3df. Subject fits inside the central square, generous empty margins.
No text, no letters, no numbers, no logos, no people's faces, no emoji style, no glossy effects.
Landscape composition.
```

**OJT** → `-Name OJT`

```text
Minimal soft flat illustration, single centered subject: an open book with blank pages, with three small rounded steps rising from it toward a check mark, suggesting step-by-step training for a new employee.
Rounded shapes, gentle soft shadow, 2-4 colors based on #2563eb with white and light gray.
Solid pastel background #ebf2ff. Subject fits inside the central square, generous empty margins.
No text, no letters, no numbers, no logos, no people's faces, no emoji style, no glossy effects.
Landscape composition.
```

**채용요청서** → `-Name 채용요청서`

```text
Minimal soft flat illustration, single centered subject: a clipboard holding a blank form with simple gray lines instead of writing, and a pen leaning on it, suggesting a hiring request document.
Rounded shapes, gentle soft shadow, 2-4 colors based on #7c3aed with white and light gray.
Solid pastel background #f1ebff. Subject fits inside the central square, generous empty margins.
No text, no letters, no numbers, no logos, no people's faces, no emoji style, no glossy effects.
Landscape composition.
```

**회식비** → `-Name 회식비`

```text
Minimal soft flat illustration, single centered subject: two glasses clinking in a toast above a small rounded wallet with a few plain coins, suggesting a team dinner budget.
Rounded shapes, gentle soft shadow, 2-4 colors based on #0d9488 with white and light gray.
Solid pastel background #e1f5f2. Subject fits inside the central square, generous empty margins.
No text, no letters, no numbers, no logos, no people's faces, no emoji style, no glossy effects.
Landscape composition.
```

- 동전·시계처럼 숫자가 붙기 쉬운 그림은 결과에 숫자가 끼었는지 꼭 확인하고, 끼었으면 다시 만든다.
- 목록에 없는 문서는 같은 구조로 지시문을 만들어 쓰고, 쓴 지시문을 사용자에게 보여 준다.
  이 파일에 덧붙이는 일은 Claude Code 가 한다(Codex 는 이 파일을 고치지 않는다).

---

## 4. 저장 절차

1. 그림을 만든다. 마음에 들지 않으면 사용자와 상의해 다시 만든다.
2. 만든 원본(png)을 아래 스크립트로 규격에 맞춰 저장한다. 4:3 가운데 자르기, 1200×900px,
   300KB 이하 jpg 로 자동 변환된다.

   ```powershell
   powershell -ExecutionPolicy Bypass -File scripts\fit-cover-image.ps1 -Source "<원본 경로>" -Name 경조사
   ```

   - 결과: `public/img/covers/경조사.jpg`
   - 같은 이름이 이미 있으면 덮어쓴다. 기존 그림을 바꾸는 요청이 아니면 먼저 사용자에게 확인한다.
   - "원본이 작아서 확대합니다" 경고가 나오면 더 큰 크기로 다시 만든다.
   - 본문 삽화는 `-OutDir public\img\illust` 를 붙인다(비율이 4:3이 아니면 `-Width`·`-Height` 도 지정).
3. 원본 파일은 프로젝트 폴더 밖(기본 생성 위치)에 그대로 두고, 저장소 안에는 결과물만 남긴다.
4. 완성 파일을 열어 확인한다: 가운데 정사각형만 봐도 무엇인지 알 수 있는지, 글자가 끼지 않았는지.
5. 사용자에게 아래처럼 알린다.
   - 저장한 파일 경로와 크기
   - "사이트에 반영하려면 Claude Code 에 **'커버 이미지 반영해줘'** 라고 요청하세요."

---

## 5. 참고 — 사이트 쪽 연결 방식 (Codex 는 하지 않음)

Claude Code 는 문서 맨 위 frontmatter 에 `cover: /img/covers/경조사.jpg` 를 넣고
빌드 검사 → 커밋 → 배포한다. `cover` 는 `/img/` 로 시작하는 png·jpg·webp 경로만 허용된다
(`src/content.config.ts`). 그림이 있으면 홈 카드에서 색 상자·아이콘 대신 그림이 보인다.
