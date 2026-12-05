# SETUP

확인한 환경: WSL (Ubuntu), TeX Live 2021 (Debian 패키지), sudo는 비밀번호가 필요해 쓰지 않음.

## 원래 설치되어 있던 것

- xelatex, lualatex, pdflatex
- tikz (pgf), pgfplots, standalone, xcolor, amsmath, fontspec
- 한글: xetexko, xeCJK
- Python: PyMuPDF 1.28.2, Pillow

## 추가로 설치한 TeX package

사용자 영역 (`~/texmf`)에 tlmgr usermode로 설치. 이 컴퓨터의 TeX Live가 2021판이라 같은 판의 보관 저장소를 쓴다.

```bash
tlmgr init-usertree
tlmgr --usermode --repository https://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2021/tlnet-final install siunitx kotex-utf kotex-plain cjk-ko
```

- siunitx: 단위와 숫자 표기
- kotex-utf, kotex-plain, cjk-ko: xetexko가 읽는 한글 파일 (cjk-ko에 kolabels-utf.sty가 있음)

## 한글 글꼴

시스템 글꼴 설정 없이, style.sty에서 Windows 글꼴 파일을 경로로 직접 읽는다.

```latex
\setmainhangulfont{malgun.ttf}[Path=/mnt/c/Windows/Fonts/, BoldFont=malgunbd.ttf]
```

## 없는 것

- pdftoppm (poppler-utils): sudo가 필요해 설치하지 않음. PNG 변환은 PyMuPDF로 한다
