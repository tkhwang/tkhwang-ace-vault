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
4. (선택) [Knowledge Flow 플러그인](#knowledge-flow-연동-선택)으로 Todoist에 저장한 링크를 `+`로 가져옵니다.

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

다른 컴퓨터 등에서 내 vault를 다시 clone하면 `upstream`이 없습니다. remote 설정은 저장소에 저장되지 않기 때문입니다. 그 폴더에서 `./x/setup.sh`를 실행하면 다시 연결됩니다.

### 2. Obsidian에서 열기

**Open folder as vault**를 누르고 내 vault 폴더를 선택합니다. 새 노트 위치(`+`), 데일리 노트, 템플릿, 첨부 파일 폴더는 이미 설정되어 있습니다.

처음에는 `home.md`를 여세요. 주요 노트로 가는 링크가 모여 있습니다. 평소에는 오늘의 데일리 노트에서 시작하면 됩니다. **Settings → Daily notes → Open daily note on startup**을 켜면 자동으로 열립니다. `home.md`는 탭을 고정하거나 북마크에 추가해 두면 편합니다.

### 3. AI 연결하기

`ai/me.md`의 `[ ]` 항목을 채운 뒤 vault 폴더에서 Claude Code를 실행합니다. `CLAUDE.md`가 `ai/`의 규칙을 자동으로 불러옵니다.

**vault의 모든 노트는 AI가 읽을 수 있다고 생각하세요.** AI에게 숨기는 폴더는 없으므로, 보이고 싶지 않은 내용은 vault 밖에 보관하세요.

다른 AI 도구를 쓴다면 `ai/`의 `me.md`와 `rules.md`를 읽게 하면 됩니다.

## 폴더 구조

| 폴더 | 용도 |
|---|---|
| `+` | inbox. 아직 정리하지 않은 노트 |
| `atlas` | 지식. 내 생각, 읽은 자료, 주제별 지도 |
| `calendar` | 시간. 데일리 노트 |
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

## Knowledge Flow 연동 (선택)

[knowledge-flow](https://github.com/tkhwang/knowledge-flow)는 Todoist Inbox에 저장한 링크를 Obsidian 노트로 만드는 플러그인입니다. 휴대폰에서 논문, 영상, 글을 Todoist로 공유해 두면 `+`에 작업마다 노트가 하나씩 생깁니다.

- Todoist는 **읽기만** 합니다. 작업을 완료하거나 수정하지 않습니다.
- 링크가 없는 작업과 Inbox 밖의 프로젝트는 가져오지 않습니다.
- Obsidian을 열 때, 그리고 열려 있는 동안 5분마다 가져옵니다.
- 템플릿을 지정하지 않으면 내장 템플릿을 씁니다. API token을 등록하기 전에 플러그인 설정의 **Template**을 `x/templates/source.md`로 지정하세요(대소문자 구분). 토큰을 등록하면 가져오기가 시작될 수 있고, 이미 가져온 노트는 다시 쓰지 않습니다.

**설치** (데스크톱 전용, Obsidian 1.11.4 이상, Node.js와 pnpm 필요)

```sh
git clone https://github.com/tkhwang/knowledge-flow.git
cd knowledge-flow
pnpm install
pnpm local <my-vault-경로>
```

1. Obsidian을 다시 열고 **Settings → Community plugins**에서 **Knowledge Flow**를 켭니다.
2. 플러그인 설정에서 Todoist API token을 등록합니다. 토큰은 Todoist의 **Settings → Integrations → Developer**에 있습니다.
3. 바로 가져오려면 명령 팔레트에서 **Knowledge Flow: Import now**를 실행합니다.

저장 폴더(`+`)의 기본값은 이 vault에 맞춰져 있습니다. vault를 여러 컴퓨터에서 동기화한다면 중복을 막기 위해 한 대에서만 켜세요.

## 템플릿 업데이트 받기

```sh
git fetch upstream
git merge upstream/main
```

### `ai/mi.md`가 남아 있는 vault

폴더와 AI용 파일을 단순하게 정리했습니다. merge한 뒤 다음을 진행하세요.

1. 직접 만든 노트를 `efforts/areas/`에서 `efforts/on/`이나 `efforts/simmering/`으로, `atlas/maps/`에서 `atlas/`로 옮깁니다.
2. `ai/mi.md`, `ai/vault-map.md`, `ai/skill-map.md`는 `ai/rules.md` 하나로 합쳐졌습니다. 직접 고친 적이 있다면 충돌이 날 수 있습니다. 내 규칙은 `ai/rules.md`로, *Current focus*는 `efforts/now.md`로 옮긴 뒤 옛 파일을 `git rm`으로 지웁니다. Git이 이미 `atlas/`로 옮긴 지도 노트를 충돌로 표시하면 `git add`만 하면 됩니다.
3. `calendar/journal/`은 더 이상 AI가 읽지 않는 폴더가 아닙니다. **다음 AI 세션을 시작하기 전에** 보이고 싶지 않은 글은 vault 밖으로, 나머지는 `calendar/daily/` 등 맞는 곳으로 옮기세요.
4. 옛 파일로 연결된 링크를 새 파일로 바꾸고, 변경 내용을 확인한 뒤 commit합니다.

```sh
git ls-files -z '*.md' | xargs -0 perl -pi -e 's/\[\[(mi|skill-map|vault-map)(?=[]|#])/[[rules/gi'
```

### 소문자 이름으로 바뀌기 전에 만든 vault

예전에는 파일과 폴더 이름이 `AI/Vault Map.md` 같은 형식이었습니다. vault에 `AI/Vault Map.md`가 있다면 위의 merge 대신 아래 절차를 한 번만 실행하세요. 그러지 않으면 내 노트가 옛 폴더에 남아 AI와 Obsidian 설정이 찾지 못합니다.

1. 모든 변경을 commit하거나 백업하고 Obsidian을 닫습니다.
2. 폴더와 템플릿 노트의 이름을 먼저 바꾼 뒤 merge합니다. 내 노트도 함께 옮겨집니다.

```sh
for old in AI/{History,Skills} Atlas/{Dots,Maps,Sources} Calendar/{Daily,Journal} \
  Efforts/{Areas,On,Simmering,Sleeping} x/{Attachments,Templates} AI Atlas Calendar Efforts \
  ai/{MI,"Skill Map","Vault Map"}.md atlas/maps/{"Map of Maps",Repos}.md \
  "atlas/sources/Vault design references.md" calendar/journal/Journal.md efforts/{Efforts,Now}.md \
  x/templates/{Daily,Dot,Effort,Map,Monthly,Source}.md "x/How This Vault Works.md" Home.md; do
  new="$(dirname "$old")/$(basename "$old" | tr '[:upper:] ' '[:lower:]-')"
  git mv "$old" "$old-tmp" && git mv "$old-tmp" "$new"
done
git mv atlas/maps/*.md atlas/
git commit -m "Rename to lowercase"

git fetch upstream
git merge -X find-renames=30% upstream/main
```

3. `ai/mi.md`, `ai/vault-map.md`, `ai/skill-map.md`는 고친 적이 없어도 충돌로 표시됩니다. 바로 위 절차대로 정리하세요. `calendar/journal/journal.md`도 충돌하니 `git rm`으로 지웁니다. 그 밖의 충돌은 템플릿이 바꾼 줄을 직접 고친 적이 있는 경우입니다. 내 내용을 살리고 경로만 새 소문자 이름으로 맞춘 뒤 commit합니다.
4. 이름에 공백이 있던 템플릿 노트로 연결된 내 노트의 링크를 고칩니다. 이어서 바로 위 절차의 링크 변경 명령을 실행하고(이미 했더라도 다시), 변경 내용을 확인한 뒤 commit합니다.

```sh
git ls-files -z '*.md' | xargs -0 perl -pi -e 's/\[\[(Map of Maps|Skill Map|Vault Map|Vault design references|How This Vault Works)(?=([]|#]))/my ($t, $n) = ($1, $2); (my $s = lc $t) =~ tr{ }{-}; "[[$s" . ($n eq "]" ? "|$t" : "")/ge'
```

직접 만든 노트의 파일 이름은 그대로 두어도 됩니다.

## 출처와 라이선스

[ptheta/vault-template](https://github.com/ptheta/vault-template)에서 시작했습니다. ACE 폴더 구조와 AI 3계층 모델은 Nick Milo의 Linking Your Thinking에서 가져왔습니다. 기본 포함된 Obsidian 스킬은 [obsidianmd/obsidian-skills](https://github.com/obsidianmd/obsidian-skills)([MIT](ai/skills/LICENSE-obsidian-skills.txt))에서 가져왔습니다. 라이선스는 [MIT](LICENSE)입니다.
