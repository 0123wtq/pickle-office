# pickle-office

규님 전용 **백억걸 비서실** 대시보드입니다. 페이지 전체가 **AES-256-GCM**으로 잠겨 있고, 접속 비밀번호를 넣어야 내용이 열립니다.

- `index.html` — 잠금 화면 + 암호문(ciphertext). 평문 데이터는 들어 있지 않습니다.
- `assets/office-hero.webp` · `.jpg` — 비서실 대표 일러스트(공개 이미지)

## 어떻게 잠겨 있나

1. 대시보드 본문(JSON→HTML)을 비밀번호에서 뽑은 키로 암호화합니다.
   - `PBKDF2-HMAC-SHA256` 310,000회 + 무작위 16바이트 salt → 256비트 키
   - `AES-256-GCM`, 무작위 12바이트 IV
2. 브라우저에서 WebCrypto(`crypto.subtle`)로만 복호화합니다. 비밀번호는 어디로도 전송되지 않습니다.
3. "이 기기(브라우저)에 비밀번호 기억하기"를 켜면 그 기기에만 키를 저장해 다음부터 바로 열립니다. `🔒 잠금` 버튼을 누르면 저장된 키를 지우고 화면 내용도 DOM에서 제거합니다.

## 원칙

- 공개 저장소이므로 **평문 이메일·계정·비밀번호·전화번호·주소는 절대 올리지 않습니다.** 커밋되는 것은 암호문뿐입니다.
- 빌드 원본(`data.json`, `template.html`, `build.py`, `password.txt`)은 `.gitignore`로 제외된 **로컬 전용** 파일입니다.
- 검색 노출을 막기 위해 `noindex` 메타 태그를 둡니다.

## 갱신 방법 (로컬)

```bash
cd documents/pickle-office
# 1) data.json 만 고친다 (날짜·루틴·채널·보드·계정)
# 2) 암호화 + 푸시
./publish.sh "chore: 12-02 아침 브리핑 갱신"
```

`build.py`가 `data.json`을 렌더링 → 암호화 → `index.html` 생성 → 평문 노출 검사(이메일·전화번호·계정 식별자·비밀번호) 통과 후 커밋·푸시합니다. 검사에 걸리면 배포가 중단됩니다.

Pages가 자동 재배포되며 약 1분 뒤 <https://0123wtq.github.io/pickle-office/> 에 반영됩니다.

## 비밀번호

비밀번호는 저장소에 없습니다. 로컬 `password.txt`(또는 `build.py --password`)에만 두고, 잊으면 로컬에서 `build.py`를 다시 돌려 새 비밀번호로 재암호화합니다.
