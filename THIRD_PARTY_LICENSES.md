# THIRD_PARTY_LICENSES

이 파일은 Hangul Japanese IME 의 설치 폴더(`THIRD_PARTY_LICENSES.md`)에 함께 설치된다. 설정 프로그램의 정보 탭에서 열 수 있다.
정본은 프로젝트 루트의 이 파일이며, `doct/THIRD_PARTY_LICENSES.md` 는 이 파일을 가리키는 안내만 둔다.

아래 표의 "위치" 열과 "해시"·"도입 방침" 절에 나오는 `third_party/…`, `dict/src/…`, `PROGRESS.md` 는 **소스 프로젝트 기준의 경로**이며 배포 ZIP 과 설치 폴더에는 들어 있지 않다. 배포물에 들어 있는 고지문 원문은 `licenses\` 폴더의 두 파일과 이 파일의 "고지문 (원문)" 절이다.

| 구성 요소 | 버전 | 라이선스 | 위치 | 출처 |
| --- | --- | --- | --- | --- |
| doctest (단일 헤더 테스트 프레임워크) | v2.4.11 | MIT | `third_party/doctest/doctest.h`, 전문은 `third_party/doctest/LICENSE.txt` | https://github.com/doctest/doctest/releases/tag/v2.4.11 (`doctest/doctest.h`, `LICENSE.txt`) |
| SQLite amalgamation (사용자 사전·학습) | 3.52.0 | 공개 도메인 | `third_party/sqlite3/{sqlite3.c, sqlite3.h, sqlite3ext.h}`, 출처 기록 `third_party/sqlite3/README.txt` | npm `sqlite3@6.0.1` 안의 `deps/sqlite-autoconf-3520000.tar.gz` (sqlite.org 의 공식 amalgamation). 샌드박스에서 sqlite.org 가 막혀 있어 이 경로 사용 |
| Mozc 오픈소스 사전 (`dictionary_oss`, 기본 사전 `base.dic` 의 원본) | 커밋 `183f4c761ca8b20e791ba32e1a73a67361480b7b` | Mozc: BSD 3-Clause. 사전 데이터는 IPAdic (NAIST) / ICOT / 오키나와 사전 고지문이 붙는다 (아래) | `dict/src/dictionary00.txt ~ 09.txt`, `dict/src/id.def`, 고지문 `dict/src/README_mozc_dictionary_oss.txt`, `dict/src/LICENSE_mozc.txt` | https://github.com/google/mozc `src/data/dictionary_oss/` |
| Mozc 오픈소스 연접 비용·품사 정의 (`connection_single_column.txt`, `id.def`, 문장 변환용 `conn.bin` 의 원본) | 커밋 `183f4c761ca8b20e791ba32e1a73a67361480b7b` | 위 Mozc 사전과 같은 폴더의 자료: Mozc BSD 3-Clause 와 아래 고지문 | `dict/src/connection_single_column.part00.txt`, `part01.txt` (원본 한 파일을 줄 경계에서 둘로 나눔), `dict/src/id.def` | https://github.com/google/mozc `src/data/dictionary_oss/` |
| libhangul 한자 사전 (`hanja.txt`) 과 특수문자 표 (`mssymbol.txt`) (한국어 모드 한자 변환, Phase 18) | 받은 커밋 해시는 기록하지 못함 (2026-12) | BSD 3-Clause (Copyright (c) 2005-2014 Choe Hwanjin). 전문은 각 파일 머리말에 있다 | `dict/hanja.txt`, `dict/mssymbol.txt` (사용자 승인 2026-12-07, 0.10.0 배포 ZIP 의 `dict\` 에 포함) | https://github.com/libhangul/libhangul `data/hanja/` |

## 해시

- `doctest.h` SHA-256: `44faa038e9c3f9728efbda143748d01124ea0a27f4bf78f35a15d8fab2e039fb`
- `sqlite3.c` `a503acc9fe98f628eed36eb2aa2116a26f2541270d757f9b7cdbc2f19eb72b8f`, `sqlite3.h` `37537d6131c1d2e507b34a6cee5590e27cedb7d82f543f257afbc72c0cbbcc22`, `sqlite3ext.h` `ac9645e5c9ff0cf176efdd6e75cb5e98f46295d38e02db5c4d208826a39ab4be`
- `hanja.txt` SHA-256 `b1004034589f1357daaea3534a6136f6b5ef825afa8779886b20f0b7908bbe3b` (6,452,537 바이트), `mssymbol.txt` `4189b27cdf3dd802cba293b2e1abd0cff508585e3e9c31f59169815acdbd0fbb` (10,264 바이트)
- Mozc 사전 원본과 `base.dic` 의 해시는 `PROGRESS.md` 의 "기본 사전 원본 기록"에 있다
- 연접 비용 원본(36,428,642 바이트) SHA-256 `68823a1f6617372ccb89afdbcb334d7a0bcfa82c9c5dda03fc1f80f1cab5c48e`, 조각 `part00` `4ccbd8dd7a7c64fc2adfed84f7a30400b29ed84069ef3bb79ac27d7449027035`, `part01` `b099d308072f2df7089f232eaaec599b2800274ab0ab8115e6c6e4d923fe987b`, 만든 `conn.bin` `6fbd57f65c895a5e6303dfbbbdc910b15138119addf2c047bb6057bf4c64d969`

## 배포물에 들어가는 구성 요소

| 구성 요소 | 배포물에 포함? | 비고 |
| --- | --- | --- |
| SQLite (공개 도메인) | 포함 (HangulJapaneseIME.dll, 설정 프로그램에 정적 링크) | 고지 의무는 없으나 출처를 기록한다 |
| Mozc 오픈소스 사전에서 만든 `dict\base.dic` | 포함 (`dict\` 폴더) | 아래 고지문을 함께 둔다. 설치 폴더의 `licenses\` 에도 같은 원문이 있다 |
| Mozc 연접 비용에서 만든 `dict\conn.bin` | 포함 (`dict\` 폴더) | `base.dic` 와 같은 고지문이 적용된다 |
| libhangul `hanja.txt`, `mssymbol.txt` (BSD 3-Clause) | 포함 (`dict\` 폴더, 파일을 고치지 않고 그대로) | 이진 배포 때 저작권 고지와 조건을 재현해야 하므로 파일 머리말을 지우지 않는다 |
| doctest (MIT) | 포함하지 않음 | 시험 실행 파일에만 쓰인다 |

## 고지문 (원문)

기본 사전(`base.dic`)과 연접 비용(`conn.bin`)에는 다음 두 파일의 내용을 그대로 동봉한다. 아래는 그 전문이다.
설치 폴더의 `licenses\LICENSE_mozc.txt`, `licenses\README_mozc_dictionary_oss.txt` 가 같은 내용이다.

### 1. Mozc 라이선스 (`LICENSE_mozc.txt`)

```text
Copyright 2010-2018, Google Inc.
All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are
met:

  * Redistributions of source code must retain the above copyright
    notice, this list of conditions and the following disclaimer.
  * Redistributions in binary form must reproduce the above
    copyright notice, this list of conditions and the following disclaimer
    in the documentation and/or other materials provided with the
    distribution.
  * Neither the name of Google Inc. nor the names of its
    contributors may be used to endorse or promote products derived from
    this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
"AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR
A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT
OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

---

Files: src/data/dictionary*

Copyright 2000, 2001, 2002, 2003 Nara Institute of Science
and Technology.  All Rights Reserved.

Use, reproduction, and distribution of this software is permitted.
Any copy of this software, whether in its original form or modified,
must include both the above copyright notice and the following
paragraphs.

Nara Institute of Science and Technology (NAIST),
the copyright holders, disclaims all warranties with regard to this
software, including all implied warranties of merchantability and
fitness, in no event shall NAIST be liable for
any special, indirect or consequential damages or any damages
whatsoever resulting from loss of use, data or profits, whether in an
action of contract, negligence or other tortuous action, arising out
of or in connection with the use or performance of this software.

A large portion of the dictionary entries
originate from ICOT Free Software.  The following conditions for ICOT
Free Software applies to the current dictionary as well.

Each User may also freely distribute the Program, whether in its
original form or modified, to any third party or parties, PROVIDED
that the provisions of Section 3 ("NO WARRANTY") will ALWAYS appear
on, or be attached to, the Program, which is distributed substantially
in the same form as set out herein and that such intended
distribution, if actually made, will neither violate or otherwise
contravene any of the laws and regulations of the countries having
jurisdiction over the User or the intended distribution itself.

NO WARRANTY

The program was produced on an experimental basis in the course of the
research and development conducted during the project and is provided
to users as so produced on an experimental basis.  Accordingly, the
program is provided without any warranty whatsoever, whether express,
implied, statutory or otherwise.  The term "warranty" used herein
includes, but is not limited to, any warranty of the quality,
performance, merchantability and fitness for a particular purpose of
the program and the nonexistence of any infringement or violation of
any right of any third party.

Each user of the program will agree and understand, and be deemed to
have agreed and understood, that there is no warranty whatsoever for
the program and, accordingly, the entire risk arising from or
otherwise connected with the program is assumed by the user.

Therefore, neither ICOT, the copyright holder, or any other
organization that participated in or was otherwise related to the
development of the program and their respective officials, directors,
officers and other employees shall be held liable for any and all
damages, including, without limitation, general, special, incidental
and consequential damages, arising out of or otherwise in connection
with the use or inability to use the program or any product, material
or result produced or otherwise obtained by using the program,
regardless of whether they have been advised of, or otherwise had
knowledge of, the possibility of such damages at any time during the
project or thereafter.  Each user will be deemed to have agreed to the
foregoing by his or her commencement of use of the program.  The term
"use" as used herein includes, but is not limited to, the use,
modification, copying and distribution of the program and the
production of secondary products from the program.

In the case where the program, whether in its original form or
modified, was distributed or delivered to or received by a user from
any person, organization or entity other than ICOT, unless it makes or
grants independently of ICOT any specific warranty to the user in
writing, such person, organization or entity, will also be exempted
from and not be held liable to the user for any such damages as noted
above as far as the program is concerned.

---

Files: src/data/dictionary*

Public Domain Dataです。使用・変更・配布に関しては一切の制限をつけません。
商品などに組み込むことも自由に行なってください。すでにいくつかの辞書には沖縄辞書が採用されています。
勝手ながら、沖縄辞書に寄贈された辞書も in the Public Domain' 扱いとさせていただきます。
```

### 2. Mozc 오픈소스 사전 설명과 IPAdic / NAIST / ICOT / 오키나와 사전 고지 (`README_mozc_dictionary_oss.txt`)

```text
Open source mozc dictionary is different from the dictionary
used for Google Japanese Input. The differences are as follows:

- Large vocabulary set generated from the Web corpus is not included.
- The vocabulary set is basically the same as that of IPAdic.
  The licenses of IPAdic is found below.
  Here's the version of IPAdic Mozc uses.
  * mecab-ipadic-2.7.0-20070801 (ipadic-2.7.0)
- Okinawa Dictionary is used to enrich named entities.
  http://sourceforge.jp/projects/o-dic/
  The license of Okinawa dictionary is found below.
- Google manually added some extra adjective/verbs which are not in IPAdic.
- Many Katakana words are included in the dictionary. They are collected as unknown words
  during the text processing over the Web data.
- To improve the conversion quality of Mozc, several compound words
  (like 社員証, 再起動) are added. We basically collected these compounds from the Web
  by using MeCab and IPAdic.
- Open source version doesn't include Japanese postal code dictionary.

You can add zip code dictionary by follows:
1. Download zip code data from http://www.post.japanpost.jp/zipcode/download.html
2. Extract them
3. Update zip_code_seed.tsv by
  PYTHONPATH="${PYTHONPATH}:../../"  \
    python ../../dictionary/gen_zip_code_seed.py \
    --zip_code=KEN_ALL.CSV --jigyosyo=JIGYOSYO.CSV >> dictionary09.txt


-------------------------------------------------------------------------------
IPAdic is licensed as follows:

Copyright 2000, 2001, 2002, 2003 Nara Institute of Science
and Technology.  All Rights Reserved.

Use, reproduction, and distribution of this software is permitted.
Any copy of this software, whether in its original form or modified,
must include both the above copyright notice and the following
paragraphs.

Nara Institute of Science and Technology (NAIST),
the copyright holders, disclaims all warranties with regard to this
software, including all implied warranties of merchantability and
fitness, in no event shall NAIST be liable for
any special, indirect or consequential damages or any damages
whatsoever resulting from loss of use, data or profits, whether in an
action of contract, negligence or other tortuous action, arising out
of or in connection with the use or performance of this software.

A large portion of the dictionary entries
originate from ICOT Free Software.  The following conditions for ICOT
Free Software applies to the current dictionary as well.

Each User may also freely distribute the Program, whether in its
original form or modified, to any third party or parties, PROVIDED
that the provisions of Section 3 ("NO WARRANTY") will ALWAYS appear
on, or be attached to, the Program, which is distributed substantially
in the same form as set out herein and that such intended
distribution, if actually made, will neither violate or otherwise
contravene any of the laws and regulations of the countries having
jurisdiction over the User or the intended distribution itself.

NO WARRANTY

The program was produced on an experimental basis in the course of the
research and development conducted during the project and is provided
to users as so produced on an experimental basis.  Accordingly, the
program is provided without any warranty whatsoever, whether express,
implied, statutory or otherwise.  The term "warranty" used herein
includes, but is not limited to, any warranty of the quality,
performance, merchantability and fitness for a particular purpose of
the program and the nonexistence of any infringement or violation of
any right of any third party.

Each user of the program will agree and understand, and be deemed to
have agreed and understood, that there is no warranty whatsoever for
the program and, accordingly, the entire risk arising from or
otherwise connected with the program is assumed by the user.

Therefore, neither ICOT, the copyright holder, or any other
organization that participated in or was otherwise related to the
development of the program and their respective officials, directors,
officers and other employees shall be held liable for any and all
damages, including, without limitation, general, special, incidental
and consequential damages, arising out of or otherwise in connection
with the use or inability to use the program or any product, material
or result produced or otherwise obtained by using the program,
regardless of whether they have been advised of, or otherwise had
knowledge of, the possibility of such damages at any time during the
project or thereafter.  Each user will be deemed to have agreed to the
foregoing by his or her commencement of use of the program.  The term
"use" as used herein includes, but is not limited to, the use,
modification, copying and distribution of the program and the
production of secondary products from the program.

In the case where the program, whether in its original form or
modified, was distributed or delivered to or received by a user from
any person, organization or entity other than ICOT, unless it makes or
grants independently of ICOT any specific warranty to the user in
writing, such person, organization or entity, will also be exempted
from and not be held liable to the user for any such damages as noted
above as far as the program is concerned.

-------------------------------------------------------------------------------
Okinawa dictionary is licensed as follows

Public Domain Dataです。使用・変更・配布に関しては一切の制限をつけません。
商品などに組み込むことも自由に行なってください。すでにいくつかの辞書には沖縄辞書が採用されています。
勝手ながら、沖縄辞書に寄贈された辞書も in the Public Domain' 扱いとさせていただきます。
```

## 도입 방침

- doctest 는 테스트 실행 파일에만 링크되며 배포 DLL 에는 포함되지 않는다.
- SQLite 는 `hji_jp` 에 정적으로 링크된다 (공개 도메인이므로 고지 의무는 없으나 출처를 기록한다).
- `dict/base.dic`, `dict/conn.bin`, `dict/src/dictionary*.txt`, `dict/src/connection_single_column*.txt` 는 크기 때문에 소스 저장소에 넣지 않는 대상이다. 배포물에는 `base.dic`, `conn.bin` 과 위 고지문을 함께 넣는다.
- 이 입력기는 코드 서명이 없다. 설치할 때 Windows 가 경고를 표시할 수 있다.
