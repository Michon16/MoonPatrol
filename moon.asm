DELTA_TIME equ 1
LARGURA equ 320
ALTURA equ 200
LARG_JIPE equ 20
ALT_JIPE equ 10
LARG_NAVE equ 14
ALT_NAVE  equ 14
ALT_CHAO        equ 7
Y_CHAO          equ 193                    ; primeira linha do chao amarelo
Y_JIPE          equ Y_CHAO - ALT_JIPE      ; 170: jipe apoiado no chao
X_INICIAL_JIPE  equ 0
PASSO_JIPE      equ 4                      ; px por tecla (mais rapido que as naves)
LIMITE_JIPE     equ LARGURA/2 - LARG_JIPE  ; nao passa da metade da tela
PULO_VEL        equ 3                      ; sobe/desce 3 px por frame
PULO_PASSOS     equ 5                      ; 5 x 3 = 15 px de altura
PULO_TOPO       equ 5                      ; frames parado la em cima
TECLA_ESQ       equ 4Bh
TECLA_DIR       equ 4Dh
TECLA_ESC       equ 01h
LIMITE_X equ LARGURA - LARG_JIPE

; STATUS
TEMPO_JOGO     equ 90              ; segundos de partida
TICKS_SEG      equ 18              ; ~18,2 ticks por segundo
VIDAS_INICIAIS equ 3
LARG_CORACAO   equ 18
ALT_CORACAO    equ 11
LARG_RELOGIO   equ 7
ALT_RELOGIO    equ 8
POS_CORACAO    equ 2*LARGURA + 151     ; centralizado
POS_RELOGIO    equ 0*LARGURA + 286

; SEGMENTO DE VIDEO
SEG_VIDEO equ 0A000H

; CORES (1 letra, em ingles - usadas nos bitmaps e no codigo)
K equ 00h   ; blacK  - preto (fundo)
W equ 0Fh   ; White  - branco
R equ 0Ch   ; Red    - vermelho claro
G equ 0Ah   ; Green  - verde claro
B equ 09h   ; Blue   - azul claro
C equ 0Bh   ; Cyan   - ciano claro
S equ 07h   ; Silver - cinza claro
Y equ 0Eh   ; Yellow - amarelo
N equ 01h   ; Navy   - azul escuro (montanhas)
T equ 03h   ; Teal   - ciano escuro (montanhas)
D equ 02h   ; Dark   - verde escuro (morros)

; MODOS
MODO_VIDEO equ 0013h
MODO_TEXTO equ 0003h

; MENU
LINHA_JOGAR equ 15
LINHAS_JOGAR equ 3
COLUNA_JOGAR equ 15

LINHA_SAIR equ 19
LINHAS_SAIR equ 3
COLUNA_SAIR equ 15

LINHA_TITULO equ 2
COLUNA_TITULO equ 4
LINHAS_TITULO equ 3

; GAME OVER
LINHA_GAME equ 3
COLUNA_GAME equ 7

LINHA_OVER equ 7
COLUNA_OVER equ 7

LINHAS_GAMEOVER equ 4

LINHA_SCORE_FINAL equ 16
COLUNA_SCORE_FINAL equ 14

; RELEVO
Y_MONT_TOPO  equ 100                             ; linha mais alta possivel

ALT_RELEVO   equ 67                             ; linhas do relevo (100 a 167)
TAM_RELEVO   equ 256                            ; colunas do bitmap (Figura 9); repete na horizontal



; TECLAS
TECLA_CIMA equ 48h
TECLA_BAIXO equ 50h
TECLA_ENTER equ 1Ch

.model small

.stack 100h

.data
    tick_inicial dw 0

    txt_jogar_topo  db 'ÚÄÄÄÄÄÄÄ¿'
    txt_jogar_meio  db '³ Jogar ³'
    txt_jogar_fim   db 'ÀÄÄÄÄÄÄÄÙ'
    TAM_JOGAR equ $ - txt_jogar_fim

    txt_sair_topo   db 'ÚÄÄÄÄÄÄÄ¿'
    txt_sair_meio   db '³ Sair  ³'
    txt_sair_fim    db 'ÀÄÄÄÄÄÄÄÙ'
    TAM_SAIR equ $ - txt_sair_fim

    txt_jogando db 'Jogando...'
    TAM_JOGANDO equ $ - txt_jogando

    titulo1 db  '                _                '
    TAM_TITULO equ $ - titulo1
    titulo2 db  '|V| _  _ __    |_) _ _|_ __ _  | '
    titulo3 db  '| |(_)(_)| |   |  (_| |_ | (_) | '      

    opcao db 0

    game1 db    ' _____ _____ _____ _____ '
    TAM_GAMEOVER equ $ - game1
    game2 db     '|   __|  _  |     |   __|'
    game3 db     '|  |  |     | | | |   __|'
    game4 db     '|_____|__|__|_|_|_|_____|'

    over1 db     ' _____ _____ _____ _____ '
    over2 db     '|     |  |  |   __| __  |'
    over3 db     '|  |  |  |  |   __|    -|'
    over4 db     '|_____|\___/|_____|__|__|'

    jipe db K,K,K,K,K,K,K,K,K,K,K,R,R,R,R,R,K,K,K,K
    db     K,K,K,K,K,K,B,K,K,K,R,R,R,C,C,C,C,K,K,K   
    db     K,K,R,R,R,K,R,R,R,R,R,C,C,C,C,C,C,R,K,K
    db     K,R,R,R,R,R,R,R,R,R,R,R,R,R,R,R,R,R,R,R
    db     K,R,R,R,R,R,R,R,R,R,R,R,R,R,R,R,R,R,B,B
    db     K,R,R,R,R,R,R,R,R,R,R,R,R,R,R,R,R,R,K,K
    db     K,B,C,R,R,R,B,C,R,R,R,R,R,R,R,B,C,R,K,K
    db     C,B,B,B,K,C,B,B,B,K,K,K,K,K,C,B,B,B,K,K
    db     B,B,B,C,K,B,B,B,C,K,K,K,K,K,B,B,B,C,K,K
    db     K,C,B,K,K,K,C,B,K,K,K,K,K,K,K,C,B,K,K,K

    nave1 db    K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,B,B,K,K,K,K,K,K
    db     K,K,K,K,B,B,B,B,B,B,K,K,K,K
    db     K,K,K,B,B,R,B,B,R,B,B,K,K,K
    db     K,K,K,B,B,B,B,B,B,B,B,K,K,K
    db     K,K,Y,Y,Y,B,B,B,B,Y,Y,Y,K,K
    db     K,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,K
    db     Y,Y,Y,Y,Y,K,K,K,K,Y,Y,Y,Y,Y
    db     K,K,R,R,K,K,K,K,K,K,R,R,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K

    nave2 db    K,K,K,K,K,K,B,B,K,K,K,K,K,K
    db     K,K,K,K,K,B,B,B,B,K,K,K,K,K
    db     K,K,K,K,B,B,B,B,B,B,K,K,K,K
    db     K,K,K,K,B,B,B,B,B,B,K,K,K,K
    db     K,K,K,K,B,B,B,R,B,B,K,K,K,K
    db     K,K,K,K,K,B,B,B,B,K,K,K,K,K
    db     K,K,K,K,R,K,B,B,K,R,K,K,K,K
    db     K,K,B,B,K,K,K,K,K,K,B,B,K,K
    db     K,B,B,B,B,K,K,K,K,B,B,B,B,K
    db     B,B,R,B,B,B,K,K,B,B,B,B,B,B
    db     B,B,B,B,B,B,R,R,B,R,B,B,B,B
    db     B,B,B,B,B,B,K,K,B,B,B,B,B,B
    db     K,B,B,B,B,K,K,K,K,B,B,B,B,K
    db     K,K,B,B,K,K,K,K,K,K,B,B,K,K

    nave3 db    K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,Y,Y,Y,Y,K,K,K,K,K
    db     K,K,K,Y,Y,Y,Y,Y,Y,Y,Y,K,K,K
    db     K,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,K
    db     Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y
    db     Y,Y,R,R,R,Y,Y,Y,Y,Y,Y,Y,Y,Y
    db     K,Y,Y,Y,Y,R,R,Y,Y,Y,Y,Y,Y,K
    db     K,K,K,K,Y,Y,Y,Y,Y,Y,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K

    coracao3 db    K,K,R,R,K,K,R,R,K,K,R,R,K,K,R,R,K,K
    db     K,K,R,R,K,K,R,R,K,K,R,R,K,K,R,R,K,K
    db     R,R,K,K,R,R,K,K,R,R,R,R,R,R,R,R,R,R
    db     R,R,K,K,R,R,K,K,R,R,R,R,R,R,R,R,R,R
    db     R,R,K,K,R,R,K,K,R,R,R,R,R,R,R,R,R,R
    db     R,R,K,K,R,R,K,K,R,R,R,R,R,R,R,R,R,R
    db     K,K,R,R,K,K,R,R,K,K,R,R,R,R,R,R,K,K
    db     K,K,R,R,K,K,R,R,K,K,R,R,R,R,R,R,K,K
    db     K,K,R,R,K,K,R,R,K,K,R,R,R,R,R,R,K,K
    db     K,K,K,K,R,R,K,K,R,R,K,K,R,R,K,K,K,K
    db     K,K,K,K,R,R,K,K,R,R,K,K,R,R,K,K,K,K

    coracao2 db    K,K,R,R,K,K,R,R,K,K,R,R,K,K,K,K,K,K
    db     K,K,R,R,K,K,R,R,K,K,R,R,K,K,K,K,K,K
    db     R,R,K,K,R,R,R,R,R,R,R,R,R,R,K,K,K,K
    db     R,R,K,K,R,R,R,R,R,R,R,R,R,R,K,K,K,K
    db     R,R,K,K,R,R,R,R,R,R,R,R,R,R,K,K,K,K
    db     R,R,K,K,R,R,R,R,R,R,R,R,R,R,K,K,K,K
    db     K,K,R,R,K,K,R,R,R,R,R,R,K,K,K,K,K,K
    db     K,K,R,R,K,K,R,R,R,R,R,R,K,K,K,K,K,K
    db     K,K,R,R,K,K,R,R,R,R,R,R,K,K,K,K,K,K
    db     K,K,K,K,R,R,K,K,R,R,K,K,K,K,K,K,K,K
    db     K,K,K,K,R,R,K,K,R,R,K,K,K,K,K,K,K,K

    coracao1 db    K,K,R,R,K,K,R,R,K,K,K,K,K,K,K,K,K,K
    db     K,K,R,R,K,K,R,R,K,K,K,K,K,K,K,K,K,K
    db     R,R,R,R,R,R,R,R,R,R,K,K,K,K,K,K,K,K
    db     R,R,R,R,R,R,R,R,R,R,K,K,K,K,K,K,K,K
    db     R,R,R,R,R,R,R,R,R,R,K,K,K,K,K,K,K,K
    db     R,R,R,R,R,R,R,R,R,R,K,K,K,K,K,K,K,K
    db     K,K,R,R,R,R,R,R,K,K,K,K,K,K,K,K,K,K
    db     K,K,R,R,R,R,R,R,K,K,K,K,K,K,K,K,K,K
    db     K,K,R,R,R,R,R,R,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,R,R,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,R,R,K,K,K,K,K,K,K,K,K,K,K,K

    relogio db    K,K,Y,Y,Y,K,K
    db     K,Y,Y,K,Y,Y,K
    db     Y,Y,Y,K,Y,Y,Y
    db     Y,Y,Y,K,Y,Y,Y
    db     Y,Y,Y,K,K,K,Y
    db     Y,Y,Y,Y,Y,Y,Y
    db     K,Y,Y,Y,Y,Y,K
    db     K,K,Y,Y,Y,K,K

    relevo     db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,N,T,N,N,T,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,N,N,N,N,N,T,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,N,N,N,K,K,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,N,N,N,N,T,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,N,K,K,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,T,T,T,T,N
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,N,T,T,T,N,N,N,T,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,N,T,K,K,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,T,T,T,T,N
    db     K,K,K,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,N,T,T,N,N,N,T,T,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,N,T,K,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,T,T,N,N
    db     N,K,K,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,N,T,T,T,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,N,T,T,T,T,T,N,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,T,T,T,N
    db     N,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,N,N,T,T,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,T,T,T,T,N
    db     N,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,T,T,T,T,T,T,T,N,T,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,N,T,T,T,N,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,T,T,T,T,N
    db     N,N,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,T,T,T,T,T,T,T,N,N,T,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,N,N,T,T,T,N,N,T,T,T,T,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,T,T,T,N,N
    db     N,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,N,T,T,T,T,T,N,N,N,T,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,N,N,N,N,N,N,T,T,T,T,N,T,T,N,T,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,K,K,N,N,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,T,T,T,N,N
    db     T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,K,K,K,N,N,T,T,T,T,T,T,N,N,N,N,N,T,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,N,N,N,N,N,N,N,T,T,T,T,T,N,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,T,T,T,T,N
    db     N,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,K,K,T,N,N,N,T,T,T,T,T,T,N,N,N,N,T,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,N,N,N,N,N,N,N,T,T,T,T,T,N,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,N,N,K,N,N,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,K,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,T,T,T,T,N
    db     N,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,N,N,N,T,T,T,T,T,T,T,N,N,N,T,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,N,N,N,N,N,N,N,T,T,T,T,T,T,N,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,N,N,N,N,N,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,N,T,T,T,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,T,T,T,T,T,T
    db     N,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,T,T,T,T,T,N,N,N,T,T,T,T,T,N,N,N,N,N,T,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,N,N,N,N,N,N,N,N,N,T,T,T,T,T,T,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,N,N,N,N,N,N,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,N,T,T,T,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,T,T,T,T,T,T
    db     N,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,T,T,T,T,T,N,N,N,T,T,T,T,N,N,N,N,N,N,T,K,K,K,K,K
    db     K,K,K,K,K,T,N,K,K,N,N,N,N,N,N,N,N,N,T,T,T,T,T,T,N,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,N,N,N,N,N,N,N,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,N,T,T,T,N,T
    db     T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,T,T,T,T,T,T,N,T,T,T,T,T,N,N,N,N,N,N,T,K,K,K,K,K
    db     K,K,K,K,K,N,N,N,K,N,N,N,N,N,N,N,N,T,T,T,T,T,T,T,N,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,N,N,N,N,N,N,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,T,T,T,T,N,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,N,T,T,T,N,T
    db     T,T,T,N,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,T,T,T,T,T,T,N,T,T,T,T,T,T,N,N,N,N,N,T,K,K,K,K,K
    db     K,K,K,K,K,N,N,N,N,N,N,T,T,N,T,T,N,T,T,T,T,T,T,T,T,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,N,N,N,N,N,N,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,T,T,T,N,N,N,N,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,T,T,T,T,N,N
    db     T,T,T,N,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,K,T,T,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,T,T,T,T,T,N,N,T,T,T,T,T,T,N,N,N,N,N,T,K,K,K,K,K
    db     K,K,K,N,N,N,N,N,N,N,N,T,T,T,T,T,T,N,T,T,T,T,T,T,T,N,N,N,T,K,K,K,K,K,K,K,K,K,T,K,K,K,T,T,T,T,T,T,N,N,N,N,N,N,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,T,T,T,N,N,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,T,T,T,T,T,N,N,N,N,K,K,N,K,K,K,K,K,K,K,K,K,K,K,K,N,N,T,T,T,T,T,N
    db     T,T,N,N,T,K,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,N,T,T,T,N,T,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,T,T,T,T,T,N,T,T,T,T,T,N,N,N,N,N,N,T,K,K,K,K,K
    db     K,K,T,N,N,N,N,N,N,N,N,N,T,T,T,T,T,T,N,T,T,T,T,T,T,N,N,N,T,K,K,K,K,K,K,K,K,T,T,T,K,T,T,T,N,T,T,N,N,N,N,N,N,N,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,T,T,T,T,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,K,N,N,N,T,T,T,T,N,T,N,N,K,N,N,K,K,K,K,K,K,K,K,K,K,K,K,N,N,N,T,T,T,T,N
    db     T,T,N,N,T,K,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,N,T,T,T,N,T,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,N,T,K,K,K,K,K
    db     T,N,N,N,N,N,N,N,N,N,N,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,K,K,K,K,K,K,K,T,T,T,T,T,T,N,T,T,T,N,N,N,N,N,T,N,N,K,K,K,K,K,K,K,K,K
    db     K,K,T,T,T,T,T,T,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,N,N,N,N,N,T,T,T,T,N,T,T,N,N,N,N,K,K,K,K,K,K,K,K,K,K,K,T,N,N,N,T,T,T,T,N
    db     T,T,N,T,T,K,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,N,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,N,N,T,K,K,K,K
    db     N,N,N,N,N,N,N,N,N,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,K,K,K,K,K,K,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,T,T,N,N,K,K,K,K,K,K,K,K,K
    db     K,K,T,T,T,T,N,N,N,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,T,N,N,N,T,T,T,T,T,T,T,T,T,N,N,N,T,K,K,K,K,K,K,K,K,K,K,N,N,N,N,T,T,T,T,T
    db     T,T,N,T,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,N,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,N,T,T,T,N,T,T,T,T,T,T,N,N,N,N,N,N,N,N,N,N,T,K,K,K
    db     N,N,T,T,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,K,K,T,T,T,T,T,T,T,T,T,T,T,T,N,T,N,N,N,N,T,N,N,N,K,K,K,K,K,K,K,K,K
    db     K,K,T,T,T,N,N,N,N,N,K,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,N,T,T,N,N,T,T,T,T,T,T,T,T,T,T,N,N,N,N,K,K,K,K,K,K,K,K,K,K,N,N,T,T,T,T,T,N,T
    db     T,T,N,T,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,N,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,N,T,T,T,N,T,T,T,T,T,T,N,N,N,N,N,N,N,N,N,N,N,N,T,K
    db     T,T,T,T,N,T,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,N,N,N,N,N,T,N,N,N,N,N,N,K,K,K,K,K,K,K
    db     K,T,T,T,N,N,N,N,N,N,K,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,N,T,N,T,K,K,K,K,K,K,K,K,K,K,N,N,T,T,T,T,T,N,T
    db     T,T,T,T,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,N,T,T,T,N,T,T,T,T,T,T,T,N,N,N,N,N,N,N,T,N,N,N,T,T
    db     T,T,T,N,N,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,T,T,T,T,T,T,N,N,N,N,T,T,T,T,T,T,T,N,N,N,N,N,N,N,N,N,N,N,K,K,K,K,K,K,K
    db     K,T,T,T,N,N,N,N,N,N,K,N,N,N,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,K,K,K,K,K,K,T,T,N,N,T,T,T,T,T,N,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,K,T,T,T,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,N,N,T,T,N,N,T,T,T,T,N,T,T
    db     T,T,T,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,T,T,T,T,T,T,N,N,N,N,N,T,T,T,T,T,T,T,T,N,N,N,N,N,N,N,N,N,N,N,K,K,K,K,K,T
    db     K,T,T,T,T,T,N,N,N,N,T,N,N,N,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,T,K,K,K,T,T,T,T,N,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,N,T,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,N,T,T,T,T,T,T,N,T,T,T,T,T,N,N,T,T,T,N,T,T,T,T,N,T,T,T
    db     T,T,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,T,N,N,N,N,N,N,N,N,T,T,T,T,T,T,N,N,N,N,N,N,N,N,N,N,N,N,T,K,K,K,T,T
    db     T,T,T,T,T,N,N,N,N,N,N,N,N,N,T,K,K,K,K,K,K,K,K,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,T,K,K,K,T,T,T,T,N,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,N,N,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,T,N,T,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,T,T,N,T,T,T,K,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,T,T,T,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,N,N,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,N,T,T,T,T,N,T,T,T,T
    db     T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,N,N,T,N,N,N,T,T,T,T,T,N,N,N,N,N,N,N,N,N,N,T,N,N,N,N,K,K,K,T,T
    db     T,T,T,T,T,N,N,T,T,N,N,N,N,N,T,K,K,K,K,K,K,K,K,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,N,N,T,N,T,K,K,K,T,T,T,T,N,T,T,T,T,T,T,T,T
    db     T,T,T,T,N,N,N,N,N,T,T,T,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,N,T,K,K,K,K,K,K,K,K,K,K,T,T,T,T,T,T,T,T,T,T,T,T,T,N,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,T,T,T,T,N,T,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,N,T,T,N,N,T,T,T,T,T,T,T,T,N,N,T,T,N,N,N,T,T,T,N,N,N,K,K,K,T,T
    db     T,T,T,T,N,N,T,T,N,N,T,T,N,N,T,N,K,K,K,K,K,K,T,T,T,T,T,N,T,T,T,T,T,N,T,T,T,T,T,T,T,T,N,N,T,N,T,T,K,K,T,T,T,T,T,T,N,T,T,T,T,T,T,T
    db     T,T,T,N,N,N,N,N,N,T,T,T,T,K,K,K,K,K,K,K,K,N,N,T,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,T,T,T,T,N,T,T,T,T,T,T,T,N,N,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,T,T,T,T,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,N,T,T,T,T,T,N,N,T,T,T,T,N,N,K,K,T,T,T
    db     T,T,T,N,T,T,T,T,N,N,T,T,N,T,T,N,K,K,K,K,K,K,T,T,T,T,T,N,N,N,T,T,T,T,T,T,N,N,N,T,T,T,N,N,T,N,T,T,K,K,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,N,N,N,N,N,N,N,N,N,T,T,T,K,K,K,K,K,K,K,N,T,T,T,T,T,T,T,T,K,K,K,K,K,K,K,K,K,K,T,T,T,T,N,T,T,T,T,T,T,T,N,T,K,K,K,K,K,K,K,K,K,K
    db     K,K,K,K,K,K,T,T,T,T,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,N,N,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,N,N,T,T,T,T,T,N,T,T,T,T,T,T,N,N,K,T,T,T
    db     T,T,N,T,T,T,T,T,T,T,T,T,N,T,T,N,K,K,K,K,K,K,T,T,T,T,N,N,N,N,N,N,N,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,K,K,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,N,N,N,T,N,T,N,T,T,T,T,K,K,K,K,K,K,T,N,T,T,T,T,T,T,T,T,N,K,K,K,K,K,K,K,K,T,T,T,T,T,T,T,N,N,T,T,T,N,T,T,K,K,K,K,K,K,K,K,K,K
    db     K,K,N,N,N,T,T,T,T,N,T,N,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,T,N,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,N,N,T,T,N,N,K,K,K,N,T,T,T,T,T,N,N,N,N,N,N,N,T,T,T,T,T,T,T,T,N,N,T,T,T,T,T,K,T,T,T,T,T,T,T,T,N,N,N,T,T,T,T
    db     T,T,T,N,N,N,T,T,T,T,T,T,T,T,K,K,K,K,K,N,N,N,T,T,T,T,T,T,T,N,N,K,K,K,K,K,K,K,K,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,K,K,K,K,K,K,K,K
    db     K,K,N,N,N,T,T,T,N,T,T,N,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,T,T,N,N,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,N,N,K,K,K,N,T,T,T,T,N,N,N,T,N,N,T,N,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T
    db     T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,K,K,K,N,N,T,T,T,T,T,T,T,T,N,N,K,K,K,K,K,K,K,N,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,N,N,K,K,K,K,K,K,K
    db     K,K,N,N,T,T,T,T,T,T,T,N,T,N,N,N,T,K,K,K,K,K,K,K,K,K,K,K,K,T,N,T,N,N,N,T,T,T,T,T,T,T,T,T,N,N,T,T,T,T,N,N,N,N,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,K,N,T,T,T,T,T,N,N,N,T,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T
    db     T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,K,K,N,T,T,N,T,T,T,T,T,N,N,N,N,T,K,K,K,K,K,N,N,T,T,T,T,T,T,T,N,N,T,T,T,T,T,T,T,N,N,K,K,K,K,K,K,K
    db     N,N,N,T,T,T,T,T,T,T,T,T,T,N,N,N,K,K,K,K,K,K,K,K,K,K,K,K,T,N,N,T,N,N,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T
    db     T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,N,N,T,N,T,T,T,T,N,N,N,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T
    db     T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,N,N,N,T,T,T,N,T,T,T,N,T,T,N,N,N,N,N,K,K,K,N,N,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,N,N,K,K,K,K,K,K,K
    db     N,N,N,T,T,T,T,N,T,T,T,T,T,N,N,N,K,K,K,K,K,K,K,K,K,K,K,T,N,N,N,T,N,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,N,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,N,N,N,T,T,T,N,N,T,N,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,T,T,T,T,T,T,T,N,T,T,T,T,N,N,N,N,K,K,K,N,N,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,N,N,T,K,K,K,K,K,K,K
    db     N,N,T,N,T,T,T,N,T,T,T,T,T,N,T,N,K,K,K,K,K,K,N,T,T,T,K,N,N,T,N,T,N,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,N,N,T,T,N,T,T,T,T,T,T,T,T,N,N,N,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,T,T,N,N,T,T,T,T,N,N,T,T,T,T,T,T,T,T,T,N,N,T,T,T,K,K,K,K,N
    db     N,N,T,N,N,T,T,T,N,T,T,T,N,T,T,N,T,K,K,K,K,K,N,T,T,T,T,T,T,T,T,N,N,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,D,D,D,T,T,T
    db     T,T,T,T,T,T,T,D,D,D,D,T,T,T,T,T,T,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,N,N,N,N,N,T,N,N,N,T,T,T,T,N,T,T,T,T,T,T,T,T,T,N,N,N,T,T,T,T,T,K,K,N
    db     N,T,T,N,T,T,T,T,T,T,T,T,N,T,T,N,N,T,K,K,K,N,N,T,T,T,T,T,T,T,T,N,N,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,D,D,T
    db     T,T,T,T,T,D,D,D,D,D,D,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,N,N,N,N,N,N,N,N,N,T,T,T,T,N,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T
    db     N,T,T,T,N,T,T,T,T,T,T,N,T,T,T,T,N,T,T,T,N,N,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,D
    db     D,T,T,D,D,D,D,G,G,G,G,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,N,N,N,N,T,T,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G
    db     G,D,D,D,D,G,G,G,G,G,G,G,D,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,T,N,T,N,N,N,T,N,T,T,T,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G
    db     G,D,D,D,D,G,G,G,G,G,G,G,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,N,T,T,N,N,T,T,T,T,T,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,D
    db     D,D,D,G,G,G,G,G,G,G,G,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G
    db     G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,T,T,T,T,T,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,D,T,T,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,T,T,D,D,G,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,D,D,G,G,G,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,D,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,D,D,G,G,G,G,G,G,G,G,D,D,D,G,D,D,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,D,D,D,T,T,T
    db     T,T,T,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,D,G,G,G,G,G,G,G,D,D,G,G,G,G,D,D,D,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,D,D,D,D,D,T
    db     D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,D,G,G,G,G,G,G,G,G,G,G,G,G,D,G,G,G,G,G,G,G,D,D,D,D,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,D,D,D,D
    db     D,D,D,G,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,D,D
    db     D,D,G,G,G,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,D
    db     D,G,G,G,G,G,G,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D
    db     D,D,D,D,D,D,D,D,D,D,D,D,D,D,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,D
    db     G,G,G,G,G,G,G,G,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
    db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,D,D,D,D,D,D,D,D,T,T,T,T,T
    db     T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D
    db     D,G,G,G,G,G,D,D,G,G,D,D,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,G,G,G,D,D,D,D,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,G,G,D,T,T,T,D
    db     D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,T,T,T
    db     T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,G,G,D,G,G,D,D,D,D,G,G,G,G,D,D,D,D,D,D,D,D,D,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,T,T,D
    db     D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,D,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,T
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,G,G,G,G,G,G,G,G,D,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D
    db     D,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,D,D
    db     G,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,G,G,G,G,D
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G
    db     G,G,G,G,G,D,D,D,D,D,G,G,G,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G
    db     G,G,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,G,D,G,G,G,G,G,G,G,G,G,D
    db     G,G,G,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,D,D,D,G,G,G,G,G,G,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G
    db     G,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,D
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,D,D,D,D,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G
    db     D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G
    db     G,D,D,D,D,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,D
    db     D,D,D,D,D,G,G,D,D,D,D,D,T,T,T,T,T,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D
    db     D,D,G,D,G,G,G,G,G,G,D,D,D,T,T,T,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D
    db     D,G,G,G,G,G,G,G,G,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G
    db     G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,T,T,T,T,T,T,T,T,T,T,T,T,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
    db     G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D

    ; Ficha: x, linha (y*LARGURA), largura, altura, bitmap  ? campos em +0, +2, +4, +6, +8
    jipe_menu  dw 0,    85*LARGURA, LARG_JIPE, ALT_JIPE, offset jipe
    nave1_menu dw 40,   85*LARGURA, LARG_NAVE, ALT_NAVE, offset nave1
    nave2_menu dw 80,   85*LARGURA, LARG_NAVE, ALT_NAVE, offset nave2
    nave3_menu dw 120,   85*LARGURA, LARG_NAVE, ALT_NAVE, offset nave3

    jipe_jogo  dw X_INICIAL_JIPE, Y_JIPE*LARGURA, LARG_JIPE, ALT_JIPE, offset jipe
    pulo_fase  db 0 ; 0 = no chao, 1 = subindo, 2 = no topo, 3 = descendo
    pulo_cont  db 0    

    score       dw 0
    vidas       db VIDAS_INICIAIS
    tempo       dw TEMPO_JOGO
    ultimo_seg  dw 0 ; tick em que o ultimo segundo foi contado

    ; Tabela: entrada (vidas-1)*2 = endereco do bitmap certo
    tab_coracao dw offset coracao1, offset coracao2, offset coracao3

    txt_score   db 'SCORE '
    num_score   db '00000'
    TAM_SCORE   equ $ - txt_score
    num_tempo   db '000'  

    relevo_prox  dw 0

.code

inicio:
    mov    ax, @data
    mov    ds, ax
    cld    

    ; muda para modo de v¡deo
    mov    ax, MODO_VIDEO
    int    10h

    mov    ax, SEG_VIDEO
    mov    es, ax

menu:
    ; limpa a tela
    mov    al, K
    call   LIMPA_TELA

    ; escreve o t¡tulo do jogo
    mov    BP, offset titulo1
    mov    CX, TAM_TITULO
    mov    DH, LINHA_TITULO
    mov    DL, COLUNA_TITULO
    mov    BL, G
    mov    SI, LINHAS_TITULO
    call   ESCREVER_LINHAS

desenha_menu:
    ; escreve JOGAR
    mov    BP, offset txt_jogar_topo
    mov    CX, TAM_JOGAR
    mov    DH, LINHA_JOGAR
    mov    DL, COLUNA_JOGAR
    mov    BL, W
    mov    SI, LINHAS_JOGAR

    cmp    opcao, 0
    jne    jogar_cor_ok
    mov    BL, R

jogar_cor_ok:
    call   ESCREVER_LINHAS

    ; escreve SAIR
    mov    BP, offset txt_sair_topo
    mov    CX, TAM_SAIR
    mov    DH, LINHA_SAIR
    mov    DL, COLUNA_SAIR
    mov    BL, W
    mov    SI, LINHAS_SAIR

    cmp    opcao, 1
    jne    sair_cor_ok
    mov    BL, R

sair_cor_ok:
    call   ESCREVER_LINHAS

laco_menu:
    mov    bx, offset jipe_menu
    call   ANIMAR_OBJETO
    mov    bx, offset nave1_menu
    call   ANIMAR_OBJETO
    mov    bx, offset nave2_menu
    call   ANIMAR_OBJETO
    mov    bx, offset nave3_menu
    call   ANIMAR_OBJETO

    ; espera X ticks
    mov    bx, DELTA_TIME
    call   ESPERAR

    ; verifica se tem tecla
    mov    ah, 01h
    int    16h
    jz     nao_tem_tecla

    ; pega a tecla
    mov    ah, 00h
    int    16h

    cmp    ah, TECLA_CIMA
    je     press_cima
    cmp    ah, TECLA_BAIXO
    je     press_baixo
    cmp    ah, TECLA_ENTER
    je     press_enter
    jmp    laco_menu

press_cima:
    mov    opcao, 0
    jmp    desenha_menu
press_baixo:
    mov    opcao, 1
    jmp    desenha_menu
press_enter:
    cmp    opcao, 0
    jne    enter_sair
    jmp    iniciar_jogo
enter_sair:
    jmp    encerra

nao_tem_tecla:
    jmp    laco_menu

iniciar_jogo:
    ; limpa a tela
    mov    al, K
    call   LIMPA_TELA

    ; desenha o ch?o
    mov    di, Y_CHAO * LARGURA
    mov    dx, LARGURA
    mov    bx, ALT_CHAO
    mov    al, Y
    call   DESENHAR_RETANGULO

    ; desenhar montanhas iniciais
    mov    cx, 0                        ; contador = coluna atual
colunas_iniciais:
    push   cx                           ; a rotina estraga o CX: guarda
    mov    di, cx                       ; DI = coluna na tela
    mov    bx, cx                       ; BX = indice na tabela (mesmo numero)
    and    bx, TAM_RELEVO - 1           ; indice = coluna MOD 256 (o bitmap se repete)
    call   DESENHAR_COLUNA_RELEVO
    pop    cx                           ; recupera o contador
    inc    cx
    cmp    cx, LARGURA
    jb     colunas_iniciais             ; ainda nao preencheu as 320 colunas da tela: proxima coluna

    mov    relevo_prox, LARGURA MOD TAM_RELEVO  ; 320 MOD 256 = 64: proxima coluna a entrar


    ; desenha o jipe inicial
    mov    word ptr [jipe_jogo], X_INICIAL_JIPE
    mov    word ptr [jipe_jogo+2], Y_JIPE*LARGURA
    mov    pulo_fase, 0
    mov    bx, offset jipe_jogo
    call   DESENHAR_OBJETO

    mov    score, 0
    mov    vidas, VIDAS_INICIAIS
    mov    tempo, TEMPO_JOGO
    mov    ah, 00h                 ; marca o tick inicial do relogio
    int    1Ah
    mov    ultimo_seg, dx

    call   DESENHAR_STATUS

laco_jogo:
    call   ROLAR_RELEVO
    call   ATUALIZAR_PULO           ; avanca o pulo 1 frame (se estiver pulando)

    mov    bx, DELTA_TIME
    call   ESPERAR

    mov    ah, 00h
    int    1Ah                     ; DX = tick atual
    mov    ax, dx
    sub    ax, ultimo_seg          ; ticks desde o ultimo segundo
    cmp    ax, TICKS_SEG
    jb     tempo_ok                ; ainda nao: segue

    add    ultimo_seg, TICKS_SEG   ; conta 1 segundo
    dec    tempo
    call   DESENHAR_STATUS
    cmp    tempo, 0
    jne    tempo_ok
    jmp    game_over               ; acabou o tempo

tempo_ok:
    cmp    vidas, 0
    jne    vidas_ok
    jmp    game_over
vidas_ok:

    mov    ah, 01h                  ; tem tecla?
    int    16h
    jz     laco_jogo
    mov    ah, 00h                  ; le a tecla
    int    16h

    cmp    ah, TECLA_ESQ
    je     jogo_esq
    cmp    ah, TECLA_DIR
    je     jogo_dir
    cmp    ah, TECLA_CIMA
    je     jogo_cima
    cmp    ah, TECLA_ESC
    jne    laco_jogo
    jmp    menu

jogo_esq:
    ; se x < PASSO_JIPE, ignora (jmp laco_jogo)
    cmp    word ptr [jipe_jogo], PASSO_JIPE
    jb     laco_jogo

    ; senao: APAGAR_OBJETO, sub word ptr [jipe_jogo], PASSO_JIPE, DESENHAR_OBJETO
    mov    bx, offset jipe_jogo
    call   APAGAR_OBJETO
    sub    word ptr [jipe_jogo], PASSO_JIPE
    call   DESENHAR_OBJETO

    jmp    laco_jogo

jogo_dir:
    ; se x >= LIMITE_JIPE, ignora
    cmp    word ptr [jipe_jogo], LIMITE_JIPE - PASSO_JIPE
    ja     laco_jogo

    ; senao: apaga, soma PASSO_JIPE no x, desenha
    mov    bx, offset jipe_jogo
    call   APAGAR_OBJETO
    add    word ptr [jipe_jogo], PASSO_JIPE
    call   DESENHAR_OBJETO
    jmp    laco_jogo

jogo_cima:
    cmp    pulo_fase, 0
    je     pode_pular
    jmp    laco_jogo 
pode_pular:
    mov    pulo_fase, 1
    mov    pulo_cont, PULO_PASSOS
    jmp    laco_jogo

game_over:
    mov    al, K
    call   LIMPA_TELA

    ; escreve "game"
    mov    BP, offset game1
    mov    CX, TAM_GAMEOVER
    mov    DH, LINHA_GAME
    mov    DL, COLUNA_GAME
    mov    BL, R
    mov    SI, LINHAS_GAMEOVER
    call   ESCREVER_LINHAS

    ; escreve "over"
    mov    BP, offset over1
    mov    CX, TAM_GAMEOVER
    mov    DH, LINHA_OVER
    mov    DL, COLUNA_OVER
    mov    BL, R
    mov    SI, LINHAS_GAMEOVER
    call   ESCREVER_LINHAS

    ; desenhar score final
    mov    bp, offset txt_score
    mov    cx, TAM_SCORE
    mov    dh, LINHA_SCORE_FINAL
    mov    dl, COLUNA_SCORE_FINAL
    mov    bl, W
    call   ESCREVER_TEXTO

go_limpa:
    mov    ah, 01h
    int    16h
    jz     go_espera
    mov    ah, 00h
    int    16h
    jmp    go_limpa

go_espera:
    mov    ah, 00h                 ; espera qualquer tecla
    int    16h
    jmp    menu

encerra:
    ; muda para modo texto
    mov    ax, MODO_TEXTO
    int    10h

    mov    ah, 4Ch
    mov    al, 0
    int    21h

    ;-----------------------------------------------------------
    ; DESENHAR_COLUNA_RELEVO
    ; Funcao:   desenha uma coluna vertical das montanhas/morros
    ; Entrada:  DI = coluna na tela (0 a 319), BX = indice na tabela do relevo
    ; Saida:    CX = 0, SI e DI alterados
    ;-----------------------------------------------------------
    DESENHAR_COLUNA_RELEVO proc
        mov  si, offset relevo
        add  si, bx                     ; SI = coluna BX da primeira linha do bitmap
        add  di, Y_MONT_TOPO * LARGURA  ; DI = topo desta coluna na tela
        mov  cx, ALT_RELEVO
col_pixel:
        mov  al, [si]                   ; cor do pixel no bitmap
        mov  es:[di], al                ; pinta na tela
        add  si, TAM_RELEVO             ; desce 1 linha no bitmap
        add  di, LARGURA                ; desce 1 linha na tela
        dec  cx
        jnz  col_pixel
        ret
    DESENHAR_COLUNA_RELEVO endp

    ;-----------------------------------------------------------
    ; ROLAR_RELEVO
    ; Funcao:   desloca o relevo 1 px para a esquerda e desenha a coluna nova
    ; Entrada:  relevo_prox
    ; Saida:    relevo_prox avancado; AX, BX, CX, DX, SI, DI alterados
    ;-----------------------------------------------------------
    ROLAR_RELEVO proc
        push ds                          ; o movsb le de DS:SI...
        mov  ax, es
        mov  ds, ax                      ; ...entao DS = video temporariamente
        mov  di, Y_MONT_TOPO * LARGURA   ; destino: coluna 0
        mov  si, Y_MONT_TOPO * LARGURA + 1 ; origem:  coluna 1
        mov  dx, ALT_RELEVO
rolar_linha:
        mov  cx, LARGURA - 1             ; copia 319 pixels da linha
        rep  movsb
        inc  si                          ; pula a ultima coluna -> proxima linha
        inc  di
        dec  dx
        jnz  rolar_linha
        pop  ds                          ; DS volta para os dados

        mov  di, LARGURA-1
        mov  bx, relevo_prox
        call DESENHAR_COLUNA_RELEVO

        inc  relevo_prox
        cmp  relevo_prox, TAM_RELEVO
        jne  retornar_rolar_relevo
        mov  relevo_prox, 0

retornar_rolar_relevo:
        ret  
    ROLAR_RELEVO endp

    ;-----------------------------------------------------------
    ; DESENHAR_STATUS
    ; Funcao:   desenha a barra de status: score, coracoes (vidas) e tempo
    ; Entrada:  variaveis score, vidas e tempo
    ; Saida:    AX, BX, CX, DX, SI, DI, BP alterados
    ;-----------------------------------------------------------
    DESENHAR_STATUS proc
        ; desenhar score
        mov  ax, score
        mov  di, offset num_score + 4
        mov  cx, 5
        call     NUM_PARA_TEXTO

        mov  bp, offset txt_score
        mov  cx, TAM_SCORE
        mov  dh, 0
        mov  dl, 0
        mov  bl, W
        call     ESCREVER_TEXTO

        ; desenhar cora‡?es
        mov  di, POS_CORACAO
        mov  dx, LARG_CORACAO
        mov  bx, ALT_CORACAO
        mov  al, K
        call     DESENHAR_RETANGULO

        cmp  vidas, 0
        je   status_relogio

        mov  bl, vidas
        mov  bh, 0
        dec  bx
        shl  bx, 1
        mov  si, word ptr [tab_coracao+bx]
        mov  di, POS_CORACAO
        mov  dx, LARG_CORACAO
        mov  bx, ALT_CORACAO
        call     DESENHAR_SPRITE

status_relogio:
        mov  si, offset relogio
        mov  di, POS_RELOGIO
        mov  dx, LARG_RELOGIO
        mov  bx, ALT_RELOGIO
        call     DESENHAR_SPRITE

        mov  ax, tempo 
        mov  di, offset num_tempo + 2
        mov  cx, 3
        call     NUM_PARA_TEXTO

        mov  bp, offset num_tempo
        mov  cx, 3
        mov  dh, 0
        mov  dl, 37
        mov  bl, W
        call     ESCREVER_TEXTO

        ret  
    DESENHAR_STATUS endp

    ;-----------------------------------------------------------
    ; DESENHAR_SPRITE
    ; Fun‡?o:   DESENHA UM SPRITE NA TELA
    ; Entrada:  SI = SPRITE, DI = POSICAO, DX = LARGURA SPRITE, BX = ALTURA SPRITE
    ; Sa¡da:    BX = 0, CX = 0, DI e SI alterados
    ;-----------------------------------------------------------
    DESENHAR_SPRITE proc
desenhar_sprite:
        mov CX, dx
        rep movsb
        add di, LARGURA
        sub di, dx

        dec bx
        jnz desenhar_sprite

        ret
    DESENHAR_SPRITE endp

    ;-----------------------------------------------------------
    ; DESENHAR_RETANGULO
    ; Fun‡?o:   DESENHA UM RETANGULO NA TELA
    ; Entrada:  AL = COR, DI = POSICAO, DX = LARGURA SPRITE, BX = ALTURA SPRITE
    ; Sa¡da:    CX = 0, BX = 0, DI alterado
    ;-----------------------------------------------------------
    DESENHAR_RETANGULO proc
desenhar_retangulo:
        mov CX, dx
        rep stosb
        add di, LARGURA
        sub di, dx

        dec bx
        jnz desenhar_retangulo

        ret
    DESENHAR_RETANGULO endp

    ;-----------------------------------------------------------
    ; ESPERAR
    ; Fun‡?o:   ESPERA X TICKS
    ; Entrada:  BX = TICKS
    ; Sa¡da:    AX, DX, AH, CX alterados
    ;-----------------------------------------------------------
    ESPERAR proc
        mov ah, 00h
        int 1Ah
        mov tick_inicial, dx

esperar_rotina:
        mov ah, 00h
        int 1Ah
        mov ax, dx
        sub ax, tick_inicial

        cmp ax, bx
        jb  esperar_rotina

        ret
    ESPERAR endp

    ;-----------------------------------------------------------
    ; MOVER_DIREITA
    ; Fun‡?o:   MOVE SPRITE PARA DIREITA 1px
    ; Entrada:  BX = ALTURA, DX = LARGURA, DI = POSICAO, SI = SPRITE
    ; Sa¡da:    DI, SI, BX, CX e AL alterados
    ;-----------------------------------------------------------
    MOVER_DIREITA proc
        push bx
        push dx
        push di

        ; apaga o sprite
        mov  al, K
        call DESENHAR_RETANGULO

        pop  di
        pop  dx
        pop  bx

        inc  di

        call DESENHAR_SPRITE

        ret  
    MOVER_DIREITA endp

    ;-----------------------------------------------------------
    ; ESCREVER_TEXTO
    ; Fun‡?o:   ESCREVE TEXTO NA TELA
    ; Entrada:  BP = ENDERE€O TEXTO, CX = TAMANHO, DH = LINHA, DL = COLUNA, BL = COR
    ; Sa¡da:    AX, AH, AL, BH alterados
    ;-----------------------------------------------------------
    ESCREVER_TEXTO proc
        push es

        mov  ax, ds
        mov  es, ax

        mov  AH, 13h
        mov  AL, 01h
        mov  BH, 0
        int  10h

        pop  es
        ret  
    ESCREVER_TEXTO endp

    ;-----------------------------------------------------------
    ; LIMPA_TELA
    ; Fun‡?o:   PINTA A TELA TODA DE PRETO
    ; Entrada:  AL = COR
    ; Sa¡da:    CX = 0, DI alterado
    ;-----------------------------------------------------------
    LIMPA_TELA proc
        mov di, 0*LARGURA+0
        mov cx, LARGURA*ALTURA
        rep stosb
        ret
    LIMPA_TELA endp

    ;-----------------------------------------------------------
    ; ESCREVER_LINHAS
    ; Fun‡?o:   ESCREVE TEXTO COM MAIS DE UMA LINHA NA TELA
    ; Entrada:  BP = ENDERE€O TEXTO, CX = TAMANHO, DH = LINHA, DL = COLUNA, BL = COR, SI = LINHAS
    ; Sa¡da:    AX, AH, AL, BH, BP, SI, DH alterados
    ;-----------------------------------------------------------
    ESCREVER_LINHAS proc
laco_escrever:
        call ESCREVER_TEXTO
        add  BP, CX
        inc  DH

        dec  SI
        jnz  laco_escrever
        ret  
    ESCREVER_LINHAS endp

    ;-----------------------------------------------------------
    ; ANIMAR_OBJETO
    ; Funcao:   move um objeto 1 px para a direita; ao chegar na borda,
    ;           apaga e volta para x = 0
    ; Entrada:  BX = endereco da ficha do objeto
    ; Saida:    AX, CX, DX, SI, DI alterados; x da ficha atualizado
    ;-----------------------------------------------------------
    ANIMAR_OBJETO proc
        push bx
        mov  di, [bx+2]
        add  di, [bx]
        mov  dx, [bx+4]
        mov  si, [bx+8]
        mov  bx, [bx+6]
        call MOVER_DIREITA
        pop  bx

        inc  word ptr [bx]

        ;chegou na borda
        mov  ax, LIMITE_X
        cmp  [bx], ax
        jb   animar_fim

        ;apagar objeto
        push bx
        mov  di, [bx+2]
        add  di, [bx]
        mov  dx, [bx+4]
        mov  si, [bx+8]
        mov  bx, [bx+6]
        mov  al, K
        call DESENHAR_RETANGULO
        pop  bx

        mov  word ptr [bx], 0

animar_fim:
        ret  
    ANIMAR_OBJETO endp

    DESENHAR_OBJETO proc
        push bx
        mov  di, [bx+2]
        add  di, [bx]
        mov  dx, [bx+4]
        mov  si, [bx+8]
        mov  bx, [bx+6]
        call DESENHAR_SPRITE
        pop  bx

        ret  
    DESENHAR_OBJETO endp

    APAGAR_OBJETO proc
        push bx
        mov  di, [bx+2]
        add  di, [bx]
        mov  dx, [bx+4]
        mov  si, [bx+8]
        mov  bx, [bx+6]
        mov  al, K
        call DESENHAR_RETANGULO
        pop  bx

        ret  
    APAGAR_OBJETO endp

    ATUALIZAR_PULO proc
        cmp  pulo_fase, 0
        je   pulo_fim                 ; no chao: nada a fazer

        mov  bx, offset jipe_jogo
        call APAGAR_OBJETO

        cmp  pulo_fase, 1
        je   pulo_subindo
        cmp  pulo_fase, 2
        je   pulo_no_topo
        ; senao, fase 3: descendo

pulo_descendo:
        add  word ptr [jipe_jogo+2], PULO_VEL*LARGURA
        dec  pulo_cont
        jnz  pulo_desenha
        mov  pulo_fase, 0
        jmp  pulo_desenha
pulo_subindo:
        sub  word ptr [jipe_jogo+2], PULO_VEL*LARGURA
        dec  pulo_cont
        jnz  pulo_desenha
        mov  pulo_fase, 2
        mov  pulo_cont, PULO_TOPO
        jmp  pulo_desenha
pulo_no_topo:
        dec  pulo_cont
        jnz  pulo_desenha
        mov  pulo_fase, 3
        mov  pulo_cont, PULO_PASSOS
pulo_desenha:
        mov  bx, offset jipe_jogo
        call DESENHAR_OBJETO

pulo_fim:
        ret  
    ATUALIZAR_PULO endp

    ;-----------------------------------------------------------
    ; NUM_PARA_TEXTO
    ; Funcao:   converte um numero em texto decimal (com zeros a esquerda)
    ; Entrada:  AX = numero, DI = endereco do ULTIMO digito do texto, CX = quantidade de digitos
    ; Saida:    texto preenchido; AX, BX, CX, DX, DI alterados
    ;-----------------------------------------------------------
    NUM_PARA_TEXTO proc
        mov  bx, 10
num_proximo:
        xor  dx, dx              ; DX = 0 (o div divide DX:AX)
        div  bx                  ; AX = AX / 10, DX = resto (0 a 9)
        add  dl, '0'             ; 7 vira '7'
        mov  [di], dl            ; escreve o digito
        dec  di                  ; anda para o digito da esquerda
        dec  cx
        jnz  num_proximo
        ret
    NUM_PARA_TEXTO endp

    end inicio