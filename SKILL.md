---
name: tikz-kit
description: Draw figures (architecture diagrams, dataflow, tile layouts) for weekly syncs and papers with TikZ, and save them as 600 dpi PNG. Use whenever the user asks to draw or update a figure.
---

# tikz-kit

## 절차

1. 그림 내용을 정한다
   - 상자 이름, 숫자, 연결은 소스 코드나 측정 결과에서 확인한 것만 넣는다
2. figure.tex를 작성한다
   - `\documentclass[tikz,border=6pt]{standalone}` + `\usepackage{style}`
   - style.sty의 style만 쓴다 (아래 표). 새 색이나 상자 모양이 필요하면 style.sty에 추가한다
   - 좌표는 cm 단위 절대 좌표 또는 positioning 상대 위치
   - 수식과 기호는 LaTeX 수식으로 쓴다 ($M_t$, $16\times16$, $W^{\mathsf T}$). Unicode 첨자 (ₜ)는 Latin Modern에 없음
3. build.sh로 출력한다
   - `./build.sh figure.tex` → PNG가 Figures 폴더에 저장됨
4. PNG를 열어 확인한다
   - 상자끼리 겹침, 화살표가 상자를 지나감, 글자가 테두리에 걸침 → 줄을 나누거나 좌표를 옮겨 다시 build

## 저장 규칙

- PNG만 `C:\Users\130bb\Desktop\ASO\12월1주차\Figures` (`/mnt/c/Users/130bb/Desktop/ASO/12월1주차/Figures`)에 저장
- figure.tex 같은 소스는 저장소에 넣지 않는다. 나중에 고칠 소스는 assets 폴더에 둔다 (위치는 아직 정하지 않음)
- compile 부산물 (.aux, .log, .pdf)은 build.sh가 임시 폴더에서 만들고 지운다

## style.sty

| style | 용도 |
|---|---|
| `sw` | software 단계 |
| `sel` | 강조할 software 단계 |
| `ctl` | controller |
| `mem` | memory, DMA |
| `arr` | 연산 array |
| `acc` | accumulator, 출력 경로 |
| `ext` | chip 밖 (L2, DRAM) |
| `band` | layer 띠 (점선 테두리) |
| `cmdarrow` | 명령 흐름: 회색 점선 |
| `abarrow` | 입력 데이터 (A, B): 파란 실선 |
| `carrow` | 출력 데이터 (C): 초록 실선 |
| `lbl` | 화살표 위 글자 (흰 배경) |
| `notetext` | 설명 글자 (빨간색) |
