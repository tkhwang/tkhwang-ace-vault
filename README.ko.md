<p align="center"><a href="./README.md">English</a> | 한국어</p>

<p align="center">
  <img src="./x/attachments/readme-hero-ko.svg" width="100%" alt="tkhwang-ace-vault, AI와 함께 쓰는 Obsidian vault 템플릿: Todoist에 저장한 링크를 Obsidian vault의 + inbox로 가져오고, Atlas(지식), Calendar(시간), Efforts(실행)로 정리합니다. AI 폴더에는 AI가 따를 규칙이 있습니다.">
</p>

<p align="center">
  AI 에이전트와 함께 쓰는 Obsidian vault 템플릿입니다.<br>
  폴더 구조, 노트 템플릿, AI용 규칙이 들어 있습니다.
</p>

## TL;DR

1. 이 저장소를 받아 Obsidian에서 **Open folder as vault**로 엽니다.
2. `ai/me.md`에 내 소개를 채웁니다.
3. 새 노트는 `+`에 쌓고, 나중에 정리합니다.
4. (선택) [Todoist Inbox 플러그인](#todoist-inbox-연동-선택)으로 Todoist에 저장한 링크를 `+`로 가져옵니다.

## 설치

### 1. 내 vault 만들기

이 저장소는 공개 템플릿이므로 개인 노트는 **별도 저장소**에 보관합니다. 스크립트가 저장소 생성과 연결을 처리합니다. 두 가지 방법 중 하나로 실행하세요.

**clone 없이 바로 실행**: 스크립트가 원하는 폴더에 템플릿을 clone합니다.

```sh
bash -c "$(curl -fsSL https://raw.githubusercontent.com/tkhwang/tkhwang-ace-vault/main/x/setup.sh)"
```

**이미 clone한 폴더에서 실행**: 폴더 이름이나 위치도 함께 바꿀 수 있습니다.

```sh
git clone https://github.com/tkhwang/tkhwang-ace-vault.git my-vault
cd my-vault
./x/setup.sh
```

[GitHub CLI](https://cli.github.com)(`gh`) 로그인이 필요합니다. 저장소 이름, 공개 범위, 폴더를 물어본 뒤 요약을 보여 주고, 확인을 받아야 변경을 시작합니다. Enter만 누르면 저장소와 같은 이름의 폴더에 **private** 저장소로 만듭니다. public을 고르면 모든 노트가 공개되니 주의하세요.

`gh`가 없다면 빈 저장소를 직접 만든 뒤 `./x/setup.sh <저장소-URL>`을 실행하거나, `bash -c` 명령 끝에 `setup <저장소-URL>`을 붙이세요.

템플릿은 `upstream`으로 남고, 노트가 템플릿 저장소로 올라가지 않도록 `upstream` push는 막아 둡니다.

### 2. Obsidian에서 열기

**Open folder as vault**를 누르고 내 vault 폴더를 선택합니다. 새 노트 위치(`+`), 데일리 노트, 템플릿, 첨부 파일 폴더는 이미 설정되어 있습니다.

### 3. AI 연결하기

`ai/me.md`의 `[ ]` 항목을 채운 뒤 vault 폴더에서 Claude Code를 실행합니다. `CLAUDE.md`가 `ai/`의 규칙을 자동으로 불러옵니다.

다른 AI 도구를 쓴다면 `ai/`의 `me.md`, `mi.md`, `vault-map.md`, `skill-map.md`를 읽게 하면 됩니다.

## 폴더 구조

| 폴더 | 용도 |
|---|---|
| `+` | inbox. 아직 정리하지 않은 노트 |
| `atlas` | 지식. 내 생각, 읽은 자료, 주제별 지도 |
| `calendar` | 시간. 데일리 노트와 저널 |
| `efforts` | 실행. 진행 중이거나 보류한 일 |
| `ai` | AI에게 알려줄 내 정보, 규칙, 스킬 |
| `x` | 템플릿, 첨부 파일, 사용 설명서 |

자세한 사용법은 [How This Vault Works](<x/how-this-vault-works.md>)에 있습니다.

## AI 스킬

스킬은 `ai/skills`에 있습니다. Claude Code가 자동으로 인식하므로 말로 요청하거나 `/daily-brief` 같은 슬래시 명령으로 실행하면 됩니다.

| 스킬 | 하는 일 |
|---|---|
| `daily-brief` | 오늘 노트, 진행 중인 일, 남은 할 일로 아침 브리핑 |
| `daily-log` | 오늘 데일리 노트에 시각과 함께 한 줄 기록 |
| `chronicler` | 대화를 그대로 `ai/history`에 저장 |
| `janitor` | 빠진 frontmatter, 깨진 링크, 고립된 노트, 정리할 inbox 노트 보고 |
| `obsidian-markdown` | 위키링크, 임베드, 콜아웃, 속성을 써서 노트 작성 |
| `obsidian-bases` | Bases(`.base`) 생성과 편집 |
| `json-canvas` | Canvas(`.canvas`) 생성과 편집 |

표의 마지막 3개는 [obsidianmd/obsidian-skills](https://github.com/obsidianmd/obsidian-skills)에서 복사했습니다. 원본 저장소에는 스킬이 4개 더 있지만 별도 설정이 필요해 넣지 않았습니다. 필요하면 [`plugins/obsidian/skills`](https://github.com/obsidianmd/obsidian-skills/tree/main/plugins/obsidian/skills)에서 해당 폴더를 `ai/skills`로 복사하세요.

- `obsidian-cli`: 실행 중인 Obsidian 앱 조작
- `obsidian-headless`: 앱 없이 Obsidian Sync와 Publish 실행 (구독 필요)
- `defuddle`: 웹 페이지에서 본문만 Markdown으로 추출
- `knap`: JSON·CSV 데이터를 템플릿에 넣어 노트 생성

## Todoist Inbox 연동 (선택)

[obsidian-todoist-inbox](https://github.com/tkhwang/obsidian-todoist-inbox)는 Todoist Inbox에 저장한 링크를 Obsidian 노트로 만드는 플러그인입니다. 휴대폰에서 논문, 영상, 글을 Todoist로 공유해 두면 `+`에 작업마다 노트가 하나씩 생깁니다.

- Todoist는 **읽기만** 합니다. 작업을 완료하거나 수정하지 않습니다.
- 링크가 없는 작업과 Inbox 밖의 프로젝트는 가져오지 않습니다.
- Obsidian을 열 때, 그리고 열려 있는 동안 5분마다 가져옵니다.

**설치** (데스크톱 전용, Obsidian 1.11.4 이상, Node.js와 pnpm 필요)

```sh
git clone https://github.com/tkhwang/obsidian-todoist-inbox.git
cd obsidian-todoist-inbox
pnpm install
pnpm local <my-vault-경로>
```

1. Obsidian을 다시 열고 **Settings → Community plugins**에서 **Todoist Inbox**를 켭니다.
2. 플러그인 설정에서 Todoist API token을 등록합니다. 토큰은 Todoist의 **Settings → Integrations → Developer**에 있습니다.
3. 바로 가져오려면 명령 팔레트에서 **Todoist Inbox: Import now**를 실행합니다.

저장 폴더(`+`)의 기본값은 이 vault에 맞춰져 있습니다. 템플릿 경로는 플러그인 설정에서 `x/templates/source.md`로 지정하세요(대소문자 구분). vault를 여러 컴퓨터에서 동기화한다면 중복을 막기 위해 한 대에서만 켜세요.

## 템플릿 업데이트 받기

```sh
git fetch upstream
git merge upstream/main
```

## 출처와 라이선스

[ptheta/vault-template](https://github.com/ptheta/vault-template)에서 시작했습니다. ACE 폴더 구조와 AI 3계층 모델은 Nick Milo의 Linking Your Thinking에서 가져왔습니다. 기본 포함된 Obsidian 스킬은 [obsidianmd/obsidian-skills](https://github.com/obsidianmd/obsidian-skills)([MIT](ai/skills/LICENSE-obsidian-skills.txt))에서 가져왔습니다. 라이선스는 [MIT](LICENSE)입니다.
