# 몽글톡

AI 세 역할이 한 채팅방에서 차례대로 답하는 로컬 웹 앱입니다. Node.js 22 이상을 권장합니다.

## 실행

Windows에서는 start.cmd를 실행합니다. 터미널에서는 `node server.cjs`를 실행하고 http://127.0.0.1:8765 를 엽니다.
외부 설정이 없으면 예시 모드만 사용할 수 있습니다.

## 실제 AI 연결

1. Codex CLI를 설치하고 `codex login`으로 로그인합니다. 현재 지원하는 제공자는 codex입니다.
2. 사용자 홈에 .mongle 폴더를 만들고 config.example.json을 그 안에 config.json으로 복사합니다.
3. cliPath에 Codex의 실제 실행 파일 또는 npm 패키지의 bin/codex.js 절대 경로를 입력합니다. Windows에서는 .cmd 또는 .ps1 대신 codex.exe 또는 codex.js를 사용합니다. JSON 경로 구분자로 /를 쓸 수 있습니다.
4. model을 비워 두면 CLI 기본 모델을 사용합니다. timeoutMs는 1000~300000 사이 정수입니다.
5. 설정 변경 후 기존 서버를 종료하고 다시 실행합니다. 채팅방에서 예시 모드 버튼을 눌러 AI 모드를 켭니다.

설정 위치는 Windows에서 `%USERPROFILE%\.mongle\config.json`, macOS와 Linux에서 `~/.mongle/config.json`입니다. 신뢰할 수 있는 실행 파일만 지정하세요. 로그인 정보는 CLI에서 관리합니다. 키나 토큰을 설정에 적지 마세요.

## 데이터와 공개 범위

채팅과 초안은 브라우저의 로컬 저장소에 보관합니다. 실제 AI 모드는 매 답변마다 방 이름과 최근 메시지 최대 18개를 Codex로 전송하며 계정 사용량이 발생할 수 있습니다. /model은 설정 준비 여부만 알려주며 로그인 성공을 보장하지 않습니다.

이 폴더만 저장소로 사용하세요. 공개할 파일은 .gitignore, README.md, config.example.json, index.html, server.cjs, start.cmd입니다. 실제 설정은 프로젝트 외부에 유지하고 커밋 전에 git diff --cached로 내용을 확인하세요.
