# THIRD_PARTY_LICENSES (라이트)

이 파일은 Hangul Japanese IME 라이트(`HangulJapaneseIMELite.exe`)와 함께 배포하는 제3자 구성 요소의 목록이다 (0.11.0).
프로젝트 전체의 정본은 프로젝트 루트의 `THIRD_PARTY_LICENSES.md` 이며, 이 파일은 라이트 배포물에 해당하는 부분만 적는다.
표의 `third_party/…` 는 **소스 프로젝트 기준의 경로**이며 라이트 배포 폴더에는 들어 있지 않다.

## 라이트 배포물에 들어가는 구성 요소

| 구성 요소 | 버전 | 라이선스 | 비고 |
| --- | --- | --- | --- |
| Microsoft Visual C++ 런타임 | (빌드 도구와 같음) | Microsoft (Visual Studio 사용 조건) | `/MT` 로 정적 링크되어 exe 안에 들어 있다. 런타임 DLL 을 따로 배포하지 않는다 |

그 밖의 제3자 구성 요소는 들어 있지 않다.

## 라이트 배포물에 들어가지 않는 것

| 구성 요소 | 이유 |
| --- | --- |
| SQLite (`third_party/sqlite3`) | `hji_jp` 라이브러리에는 컴파일되지만 라이트가 사용자 사전 코드를 부르지 않아 exe 에 링크되지 않는다 (빌드한 exe 에서 SQLite 의 문자열이 발견되지 않음) |
| Mozc 오픈소스 사전, 연접 비용 (`base.dic`, `conn.bin`) | 라이트는 자체 사전을 쓰지 않는다 (변환은 Microsoft IME) |
| libhangul 한자 사전 (`hanja.txt`, `mssymbol.txt`) | 한국어 한자 변환은 라이트에 없다 |
| doctest (MIT) | 시험 실행 파일에만 쓰인다 |
| Microsoft 일본어 IME | Windows 에 설치된 것에 로마자를 보낼 뿐이며 파일을 가져오거나 고치지 않는다 |

## 규칙 파일

`rules\` 폴더의 규칙 파일(`*.tsv`)은 이 프로젝트에서 직접 만든 것이며 `LICENSE.txt` 의 사용 조건을 따른다.
