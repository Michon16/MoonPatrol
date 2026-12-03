DELTA_TIME equ 1                      ; ticks de espera por frame
LARGURA equ 320
ALTURA equ 200
LARG_JIPE equ 20
ALT_JIPE equ 10
LARG_NAVE equ 14
ALT_NAVE  equ 14
LARG_CRATERA equ 14
ALT_CRATERA  equ 7
LARG_ROCHA   equ 12
ALT_ROCHA    equ 10
ALT_CHAO        equ 7
Y_CHAO          equ 193                    ; primeira linha do chao amarelo
Y_JIPE          equ Y_CHAO - ALT_JIPE ; 183: jipe apoiado no chao
MARGEM_JIPE equ 6                     ; px ignorados de cada lado do jipe na colisao
X_INICIAL_JIPE  equ 0
PASSO_JIPE      equ 4                      ; px por tecla (mais rapido que as naves)
LIMITE_JIPE     equ LARGURA/2 - LARG_JIPE  ; nao passa da metade da tela
PULO_VEL        equ 3                      ; sobe/desce 3 px por frame
PULO_PASSOS     equ 5                      ; 5 x 3 = 15 px de altura
PULO_TOPO       equ 5                      ; frames parado la em cima
TECLA_ESQ       equ 4Bh
TECLA_DIR       equ 4Dh
TECLA_ESC       equ 01h
LIMITE_X equ LARGURA - LARG_JIPE      ; onde os objetos do menu voltam

; OBSTACULOS
VEL_CHAO        equ 2                       ; px por frame que o chao anda
MAX_OBST        equ 4                       ; obstaculos ao mesmo tempo na tela
TAM_OBST        equ 16                      ; bytes por ficha (8 campos dw)
DIST_MIN        equ 150                     ; distancia minima entre crateras
DIST_EXTRA      equ 100                     ; + sorteio de 0 a 99
X_SURGE_CRATERA equ LARGURA - LARG_CRATERA  ; 306: entra pela direita
X_SURGE_ROCHA   equ LARGURA - LARG_ROCHA    ; 308
PONTOS_OBST     equ 50                ; cratera ou rocha
TIPO_CRATERA    equ 0
TIPO_ROCHA      equ 1
ROCHA_MIN   equ 65                    ; distancia minima da cratera ate a rocha
ROCHA_EXTRA equ 20                    ; + sorteio de 0 a 19
TIPOS_ROCHA equ 4
TIPOS_CRATERA equ 3

; NAVES
MAX_NAVES   equ 3                     ; naves por grupo
VEL_NAVE    equ 1      ; menor que PASSO_JIPE
TIPO_NAVE   equ 2
TIPOS_NAVE  equ 3                     ; desenhos diferentes de nave
NAVE_Y_MIN  equ 15
NAVE_Y_QTD  equ 68                    ; sorteia 0 a 67: y de 15 a 82
NAVE_X_MIN  equ LARGURA/2             ; so na metade direita
NAVE_X_QTD  equ 20     ; sorteia 0 a 19
NAVE_VAGA   equ 63     ; distancia entre as vagas
PONTOS_NAVE equ 100                   ; por nave destruida

; TIROS
TECLA_ESPACO equ 39h
MAX_TIROS    equ 4                    ; tiros de cada canhao ao mesmo tempo
LARG_TIRO    equ 2
ALT_TIRO     equ 4
VEL_TIRO     equ 8     ; px por frame
TIRO_X       equ 7     ; coluna do canhao dentro do jipe
LINHA_TOPO   equ 15                   ; onde o tiro de cima some

; TIROS NAVES
MAX_TIROS_N  equ 3                    ; tiros das naves ao mesmo tempo
VEL_TIRO_N   equ 4     ; px por frame
CHANCE_TIRO  equ 40    ; cada nave: 1 chance em 40 por frame

LARG_TIRO_F  equ 4
ALT_TIRO_F   equ 2
VEL_TIRO_F   equ 5                    ; px por frame
ALCANCE_F    equ 50                  ; px que o tiro da frente anda
TIRO_F_Y     equ 4     ; linha do canhao da frente no jipe

; STATUS
TEMPO_JOGO     equ 90              ; segundos de partida
TICKS_SEG      equ 18              ; ~18,2 ticks por segundo
VIDAS_INICIAIS equ 3                  ; coracoes no comeco
LARG_CORACAO   equ 18
ALT_CORACAO    equ 11
LARG_RELOGIO   equ 7
ALT_RELOGIO    equ 8
POS_CORACAO    equ 2*LARGURA + 151     ; centralizado
POS_RELOGIO    equ 0*LARGURA + 286
COLUNA_TEMPO equ 37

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
M equ 06h   ; Marrom - bordas das crateras e rochas
E equ 08h   ; cinza Escuro - sombra das rochas
H equ 0Ah                             ; fundo da cratera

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

LINHA_ANIM   equ 85                   ; linha da animacao do menu
X_NAVE1_MENU equ 40                   ; onde cada nave comeca
X_NAVE2_MENU equ 80
X_NAVE3_MENU equ 120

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

; RELEVO (Figura 9: montanhas atras, morros na frente, ate o chao)
Y_MONT_TOPO  equ 100                           ; linha de cima do relevo
ALT_RELEVO   equ Y_CHAO - Y_MONT_TOPO          ; 93 linhas: da linha 100 ate encostar no chao
TAM_RELEVO   equ 256                           ; colunas dos bitmaps; repetem na horizontal
ALT_MONT     equ 64                            ; linhas do bitmap das montanhas (100 a 163)
ALT_MORRO    equ 64                            ; linhas do bitmap dos morros
Y_MORRO      equ Y_CHAO - ALT_MORRO            ; 129: morros apoiados no chao
OFF_MORRO    equ Y_MORRO - Y_MONT_TOPO         ; 29: linha do relevo onde os morros comecam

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

        titulo1 db  '                _                '
        TAM_TITULO equ $ - titulo1
        titulo2 db  '|V| _  _ __    |_) _ _|_ __ _  | '
        titulo3 db  '| |(_)(_)| |   |  (_| |_ | (_) | '      

        opcao db 0                        ; 0 = Jogar, 1 = Sair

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

        ; Crateras (14x7)
        cratera1 db    M,M,H,H,H,H,H,H,H,H,H,H,M,M
        db     M,M,H,H,H,H,H,H,H,H,H,H,M,Y
        db     Y,M,M,M,H,H,H,H,H,H,H,M,M,Y
        db     Y,Y,Y,M,M,H,H,H,H,H,H,M,Y,Y
        db     Y,Y,Y,M,M,H,H,H,H,H,M,Y,Y,Y
        db     Y,Y,M,Y,Y,M,H,H,H,M,Y,Y,Y,Y
        db     Y,Y,Y,Y,Y,Y,M,M,M,Y,Y,Y,Y,Y

        cratera2 db    M,H,H,H,H,H,H,H,H,H,H,M,M,M
        db     Y,M,H,H,H,H,H,H,H,H,H,M,Y,Y
        db     Y,Y,M,M,H,H,H,H,H,H,M,M,Y,Y
        db     Y,Y,Y,Y,M,M,H,H,H,M,M,Y,Y,Y
        db     Y,Y,Y,Y,Y,M,M,H,H,M,Y,Y,Y,Y
        db     Y,Y,Y,Y,Y,M,Y,M,M,M,Y,Y,Y,Y
        db     Y,Y,Y,Y,Y,Y,Y,Y,M,Y,Y,Y,Y,Y

        cratera3 db    M,M,M,H,H,H,H,H,H,H,H,M,M,M
        db     Y,Y,M,H,H,H,H,H,H,H,M,Y,Y,Y
        db     Y,Y,M,H,H,H,H,H,H,M,M,Y,Y,Y
        db     Y,Y,Y,H,H,H,H,H,M,M,Y,Y,Y,Y
        db     Y,Y,Y,M,M,H,H,H,M,Y,Y,Y,Y,Y
        db     Y,Y,Y,Y,M,H,M,M,Y,Y,Y,Y,Y,Y
        db     Y,Y,Y,M,Y,M,M,M,Y,Y,Y,Y,Y,Y

        tab_cratera dw offset cratera1, offset cratera2, offset cratera3

        ; Rochas (12x10) - Figura 12. K = transparente, M = rocha, E = sombra
        rocha1 db    K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,M,E,K,K,K,K,K,K,K
        db     K,K,M,M,E,K,K,K,K,K,K,K
        db     K,M,M,E,E,K,K,K,K,K,K,K
        db     K,M,E,M,E,K,K,K,K,K,K,K
        db     K,M,M,M,M,M,K,K,K,K,K,K
        db     M,M,M,M,M,M,E,K,K,K,K,K

        rocha2 db    K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,M,E,K,K,K,K,K,K,K
        db     K,K,M,M,M,M,K,E,E,K,K,K
        db     K,K,M,M,M,M,E,E,E,K,K,K
        db     K,K,M,M,M,M,E,E,E,K,K,K
        db     K,M,M,M,M,E,E,E,E,K,K,K
        db     K,M,M,E,E,M,M,M,E,E,K,K
        db     M,M,E,M,M,M,E,E,M,E,K,K
        db     M,E,M,M,M,E,M,M,M,E,E,K

        rocha3 db    K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,E,E,E,K,K,K,K
        db     K,K,K,K,K,M,E,E,E,K,K,K
        db     K,K,K,K,M,M,M,E,E,K,K,K
        db     K,K,K,E,M,M,M,M,E,K,K,K
        db     K,K,M,M,M,M,M,E,M,E,K,K
        db     K,K,M,M,M,M,M,M,M,E,K,K
        db     K,M,M,M,E,M,M,M,E,K,K,K
        db     M,M,M,M,M,M,M,M,E,E,K,K
        db     E,M,M,M,M,M,M,E,E,E,E,K

        rocha4 db    K,K,K,K,K,E,E,K,K,K,K,K
        db     K,K,K,K,M,M,E,E,K,K,K,K
        db     K,K,K,M,M,E,E,E,K,K,K,K
        db     K,K,M,M,M,M,M,E,K,K,K,K
        db     K,K,M,M,M,M,E,E,E,E,K,K
        db     K,K,M,M,M,M,E,M,M,E,E,K
        db     K,K,M,M,M,E,M,M,M,E,E,K
        db     K,M,M,M,M,M,M,M,M,M,E,K
        db     K,M,M,M,E,M,M,M,E,M,M,E
        db     M,M,M,M,M,M,M,M,M,M,M,M

        tab_rocha   dw offset rocha1, offset rocha2, offset rocha3, offset rocha4

        ; Montanhas: 64 linhas x 256 colunas.
        montanha   db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,N,N,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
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
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,N,N,N,N,N,T,N,N,N,T,T,T,T,N,T,T,T,T,T,T,T,T,T,N,N,N,T,T,T,T,T,K,K,N
        db     N,T,T,N,T,T,T,T,T,T,T,T,N,T,T,N,N,T,K,K,K,N,N,T,T,T,T,T,T,T,T,N,N,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,N,N,N,N,N,N,N,N,N,T,T,T,T,N,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T
        db     N,T,T,T,N,T,T,T,T,T,T,N,T,T,T,T,N,T,T,T,N,N,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,N,N,N,N,T,T,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,T,N,T,N,N,N,T,N,T,T,T,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,N,T,T,N,N,T,T,T,T,T,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,T,T,T,T,T,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,N,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
        db     T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T

        ; Morros: 64 linhas x 256 colunas.
        morro      db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,D,D,D,K,K,K
        db     K,K,K,K,K,K,K,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,D,D,K
        db     K,K,K,K,K,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,D
        db     D,K,K,D,D,D,D,G,G,G,G,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G
        db     G,D,D,D,D,G,G,G,G,G,G,G,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G
        db     G,D,D,D,D,G,G,G,G,G,G,G,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,D
        db     D,D,D,G,G,G,G,G,G,G,G,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G
        db     G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,D,K,K,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,K,K,D,D,G,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,D,D,G,G,G,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,D,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,D,D,G,G,G,G,G,G,G,G,D,D,D,G,D,D,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,D,D,D,K,K,K
        db     K,K,K,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,D,G,G,G,G,G,G,G,D,D,G,G,G,G,D,D,D,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,D,D,D,D,D,K
        db     D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,D,G,G,G,G,G,G,G,G,G,G,G,G,D,G,G,G,G,G,G,G,D,D,D,D,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,D,D,D,D
        db     D,D,D,G,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,D,D
        db     D,D,G,G,G,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,D
        db     D,G,G,G,G,G,G,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D
        db     D,D,D,D,D,D,D,D,D,D,D,D,D,D,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,D
        db     G,G,G,G,G,G,G,G,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db     K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,D,D,D,D,D,D,D,D,K,K,K,K,K
        db     K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D
        db     D,G,G,G,G,G,D,D,G,G,D,D,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,G,G,G,D,D,D,D,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,D,K,K,K,D
        db     D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,K,K,K
        db     K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,G,G,D,G,G,D,D,D,D,G,G,G,G,D,D,D,D,D,D,D,D,D,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,K,K,D
        db     D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,D,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,K
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,G,G,G,G,G,G,G,G,D,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D
        db     D,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,D,D
        db     G,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,G,G,G,G,K
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G
        db     G,G,G,G,G,D,D,D,D,D,G,G,G,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G
        db     G,G,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,G,D,G,G,G,G,G,G,G,G,G,K
        db     G,G,G,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,D,D,D,G,G,G,G,G,G,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G
        db     G,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,K
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,D,D,D,D,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G
        db     D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,K
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G
        db     G,D,D,D,D,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,D
        db     D,D,D,D,D,G,G,D,D,D,D,D,K,K,K,K,K,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,K
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D
        db     D,D,G,D,G,G,G,G,G,G,D,D,D,K,K,K,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,K
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D
        db     D,G,G,G,G,G,G,G,G,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,K
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G
        db     G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,K
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,K
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,K,K,K,K,K,K,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,K
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,D,D,D,D,D,D,D,D,D,D,G,G,D,D,G,G,G,G,G,D,G,G,D,D,G,D,D,D,D,D,D,D,D,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     D,D,D,D,D,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D
        db     D,D,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,D,D,D,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,G,D,D,D,D,D,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,G,G,G,G,G,G,D,D,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,D,D,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db     G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G

        ; Ficha: +0 x, +2 linha*320, +4 largura, +6 altura, +8 bitmap
        jipe_menu  dw 0,    LINHA_ANIM*LARGURA, LARG_JIPE, ALT_JIPE, offset jipe
        nave1_menu dw X_NAVE1_MENU,   LINHA_ANIM*LARGURA, LARG_NAVE, ALT_NAVE, offset nave1
        nave2_menu dw X_NAVE2_MENU,   LINHA_ANIM*LARGURA, LARG_NAVE, ALT_NAVE, offset nave2
        nave3_menu dw X_NAVE3_MENU,   LINHA_ANIM*LARGURA, LARG_NAVE, ALT_NAVE, offset nave3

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

        relevo_prox  dw 0                 ; proxima coluna do relevo a entrar
        rf_x         dw 0   ; RESTAURAR_FUNDO: coluna da tela atual
        rf_lin       dw 0   ; RESTAURAR_FUNDO: linha inicial dentro do relevo
        rf_alt       dw 0   ; RESTAURAR_FUNDO: quantas linhas restaurar
        rf_cont      dw 0   ; RESTAURAR_FUNDO: colunas que faltam

        seed dw 0                         ; ultimo numero da RANDOM

        ; Ficha (16 bytes): +0 x, +2 linha*320, +4 largura, +6 altura, +8 bitmap,
        ; +10 ativo, +12 tipo, +14 pontuou
        obstaculos   dw MAX_OBST*8 dup(0) ; crateras e rochas
        dist         dw 0                    ; quanto o chao andou desde a ultima cratera
        prox_cratera dw DIST_MIN             ; distancia sorteada ate a proxima cratera
        ponto_rocha  dw 75                   ; em que distancia sai a rocha
        rocha_feita  db 0                 ; 1 = ja saiu a rocha desse trecho
        rocha_ferida dw 0                 ; rocha 4 que ja levou 1 tiro (0 = nenhuma)

        naves     dw MAX_NAVES*8 dup(0)
        tab_nave  dw offset nave1, offset nave2, offset nave3
        vel_atual dw 0                    ; velocidade usada na MOVER_OBSTACULOS

        tiro_cima db LARG_TIRO*ALT_TIRO dup(Y)
        tiros     dw MAX_TIROS*8 dup(0)   ; canhao de cima

        tiro_frente db LARG_TIRO_F*ALT_TIRO_F dup(R)
        tiros_f     dw MAX_TIROS*8 dup(0) ; canhao da frente (+14 = quanto ja andou)

        tiro_nave db LARG_TIRO*ALT_TIRO dup(W)
        tiros_n   dw MAX_TIROS_N*8 dup(0) ; das naves
.code

inicio:
        mov    ax, @data
        mov    ds, ax
        cld    

        ; muda para modo de video
        mov    ax, MODO_VIDEO
        int    10h

        mov    ax, SEG_VIDEO
        mov    es, ax

        ; teclado repete mais rapido quando segura a tecla
        mov    ah, 03h
        mov    al, 05h
        mov    bh, 00h                    ; menor atraso
        mov    bl, 00h                    ; maior velocidade
        int    16h

menu:
        ; limpa a tela
        mov    al, K
        call   LIMPA_TELA

        ; escreve o titulo do jogo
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
        mov    opcao, 0                   ; Jogar
        jmp    desenha_menu
press_baixo:
        mov    opcao, 1                   ; Sair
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

        ; desenha o chao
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
        mov    dx, 0                        ; desenha a coluna inteira: da linha 0...
        mov    cx, ALT_RELEVO               ; ...ate a ultima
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

        ; guarda a seed com base no tick inicial
        mov    seed, dx

        ; limpa o que sobrou da outra partida
        mov    bx, offset obstaculos
        mov    cx, MAX_OBST
        call   LIMPAR_OBSTACULOS

        mov    bx, offset naves
        mov    cx, MAX_NAVES
        call   LIMPAR_OBSTACULOS

        mov    bx, offset tiros
        mov    cx, MAX_TIROS
        call   LIMPAR_OBSTACULOS

        mov    rocha_ferida, 0
        mov    bx, offset tiros_f
        mov    cx, MAX_TIROS
        call   LIMPAR_OBSTACULOS

        mov    bx, offset tiros_n
        mov    cx, MAX_TIROS_N
        call   LIMPAR_OBSTACULOS

        call   DESENHAR_STATUS

laco_jogo:
        call   ESPERAR_RETRACO            ; evita a tela piscar
        call   ROLAR_RELEVO

        call   GERAR_OBSTACULOS

        ; move os obstaculos
        mov    vel_atual, VEL_CHAO
        mov    bx, offset obstaculos
        mov    cx, MAX_OBST
        call   MOVER_OBSTACULOS

        call   GERAR_NAVES

        ; move as naves
        mov    vel_atual, VEL_NAVE
        mov    bx, offset naves
        mov    cx, MAX_NAVES
        call   MOVER_OBSTACULOS

        ; tiros do jipe
        call   MOVER_TIROS
        call   MOVER_TIROS_F

        ; tiros das naves
        call   ATIRAR_NAVES
        call   MOVER_TIROS_N

        mov    bx, offset jipe_jogo
        call   APAGAR_ARRASTADO

        ; muda a altura do jipe
        call   ATUALIZAR_PULO

ler_teclas:
        mov    ah, 01h                  ; tem tecla
        int    16h
        jz     jogo_desenha
        mov    ah, 00h                  ; le a tecla
        int    16h

        cmp    ah, TECLA_ESQ
        je     jogo_esq
        cmp    ah, TECLA_DIR
        je     jogo_dir
        cmp    ah, TECLA_CIMA
        je     jogo_cima
        cmp    ah, TECLA_ESPACO
        je     jogo_tiro
        cmp    ah, TECLA_ESC
        jne    ler_teclas
        jmp    menu

jogo_esq:
        cmp    word ptr [jipe_jogo], PASSO_JIPE
        jb     ler_teclas             ; ja esta na borda esquerda
        sub    word ptr [jipe_jogo], PASSO_JIPE
        jmp    ler_teclas

jogo_dir:
        cmp    word ptr [jipe_jogo], LIMITE_JIPE - PASSO_JIPE
        ja     ler_teclas             ; passaria da metade da tela
        add    word ptr [jipe_jogo], PASSO_JIPE
        jmp    ler_teclas

jogo_tiro:
        call   CRIAR_TIRO
        jmp    ler_teclas

jogo_cima:
        cmp    pulo_fase, 0
        jne    ler_teclas             ; ja esta pulando
        mov    pulo_fase, 1
        mov    pulo_cont, PULO_PASSOS

; desenha o jipe na posicao nova
jogo_desenha:
        ; batidas: o jipe ta apagado aqui
        call   TESTAR_TIROS_N
        call   TESTAR_OBSTACULOS
        mov    bx, offset jipe_jogo
        call   DESENHAR_OBJETO

        ; espera o frame
        mov    bx, DELTA_TIME
        call   ESPERAR

        ; passou 1 segundo?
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
        jmp    game_over               ; acabaram as vidas
vidas_ok:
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

        ; score final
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
        ; TESTAR_TIROS_N
        ; Funcao:   ve se algum tiro das naves acertou o jipe
        ; Entrada:  tiros_n, jipe_jogo
        ; Saida:    perde uma vida se acertou; AX, BX, CX, DX, SI, DI, BP alterados
        ;-----------------------------------------------------------
        TESTAR_TIROS_N proc
                mov  bx, offset tiros_n
                mov  cx, MAX_TIROS_N
                mov  si, offset jipe_jogo     ; o alvo e sempre o jipe

tn_ficha:
                cmp  word ptr [bx+10], 0
                je   tn_proxima               ; tiro livre
                call COLIDIU
                cmp  ax, 1
                jne  tn_proxima               ; nao acertou
                call PERDER_VIDA
                ret  

tn_proxima:
                add  bx, TAM_OBST             ; proximo tiro
                dec  cx
                jnz  tn_ficha

                ret  
        TESTAR_TIROS_N endp

        ;-----------------------------------------------------------
        ; MOVER_TIROS_N
        ; Funcao:   desce os tiros das naves
        ; Entrada:  tiros_n
        ; Saida:    AX, BX, CX, DX, SI, DI, BP alterados
        ;-----------------------------------------------------------
        MOVER_TIROS_N proc
                mov  bx, offset tiros_n
                mov  cx, MAX_TIROS_N

mn_ficha:
                push cx                       ; as rotinas mudam o CX
                cmp  word ptr [bx+10], 0
                je   mn_proxima               ; tiro livre
                call APAGAR_ARRASTADO

                cmp  word ptr [bx+2], (Y_CHAO-ALT_TIRO-VEL_TIRO_N)*LARGURA
                jbe  mn_desce

                mov  word ptr [bx+10], 0      ; chegou no chao

                jmp  mn_proxima

mn_desce:
                add  word ptr [bx+2], VEL_TIRO_N*LARGURA

                ; nao deixa o tiro metade no ceu e metade na montanha
                cmp  word ptr [bx+2], (Y_MONT_TOPO-ALT_TIRO)*LARGURA
                jbe  mn_desenha
                cmp  word ptr [bx+2], Y_MONT_TOPO*LARGURA
                jae  mn_desenha
                mov  word ptr [bx+2], Y_MONT_TOPO*LARGURA

mn_desenha:
                call DESENHAR_OBJETO

mn_proxima:
                pop  cx
                add  bx, TAM_OBST
                dec  cx
                jnz  mn_ficha 
                ret  

        MOVER_TIROS_N endp

        ;-----------------------------------------------------------
        ; ATIRAR_NAVES
        ; Funcao:   sorteia quais naves atiram
        ; Entrada:  naves
        ; Saida:    tiros novos em tiros_n; AX, BX, CX, DX, SI, BP alterados
        ;-----------------------------------------------------------
        ATIRAR_NAVES proc
                mov  si, offset naves
                mov  cx, MAX_NAVES

an_nave:
                push cx                       ; ACHAR_FICHA usa o CX
                cmp  word ptr [si+10], 0
                je   an_proxima               ; nave livre
                mov  bp, CHANCE_TIRO
                call SORTEAR
                cmp  dx, 0
                jne  an_proxima               ; nao atira dessa vez

                ; procura uma ficha de tiro livre
                mov  bx, offset tiros_n
                mov  cx, MAX_TIROS_N
                call ACHAR_FICHA
                cmp  cx, 0
                je   an_proxima               ; nenhum tiro livre

                ; meio da nave, logo abaixo dela
                mov  ax, [si]
                add  ax, (LARG_NAVE-LARG_TIRO)/2
                mov  [bx], ax
                mov  ax, [si+2]
                add  ax, ALT_NAVE*LARGURA
                mov  [bx+2], ax


                mov  word ptr [bx+4], LARG_TIRO
                mov  word ptr [bx+6], ALT_TIRO
                mov  word ptr [bx+8], offset tiro_nave
                mov  word ptr [bx+10], 1

an_proxima:
                pop  cx
                add  si, TAM_OBST
                dec  cx
                jnz  an_nave

                ret  
        ATIRAR_NAVES endp

        ;-----------------------------------------------------------
        ; TESTAR_TIRO_ROCHA
        ; Funcao:   ve se o tiro da frente acertou uma rocha
        ; Entrada:  BX = ficha do tiro
        ; Saida:    BX preservado; AX, CX, DX, SI, DI, BP alterados
        ;-----------------------------------------------------------
        TESTAR_TIRO_ROCHA proc
                mov  si, offset obstaculos
                mov  cx, MAX_OBST

ttr_obst:
                cmp  word ptr [si+10], 0
                je   ttr_proxima              ; ficha livre
                cmp  word ptr [si+12], TIPO_ROCHA
                jne  ttr_proxima              ; cratera, o tiro nao pega
                call COLIDIU
                cmp  ax, 1
                jne  ttr_proxima              ; nao encostou

                mov  word ptr [bx+10], 0      ; acertou, o tiro some

                cmp  word ptr [si+8], offset rocha1
                je   ttr_zera                 ; rocha 1 nao quebra
                cmp  word ptr [si+8], offset rocha4
                jne  ttr_destroi              ; rochas 2 e 3 quebram com 1 tiro

                ; rocha 4 precisa de 2 tiros seguidos
                cmp  rocha_ferida, si
                je   ttr_destroi              ; segundo tiro
                mov  rocha_ferida, si         ; primeiro tiro
                ret  

ttr_destroi:
                mov  word ptr [si+10], 0
                cmp  word ptr [si+14], 0
                jne  ttr_apaga          ; ja pontuou no pulo
                add  score, PONTOS_OBST
ttr_apaga:
                push bx
                mov  bx, si                   ; APAGAR_OBJETO usa BX
                call APAGAR_OBJETO
                call DESENHAR_STATUS
                pop  bx

ttr_zera:
                mov  rocha_ferida, 0
                ret  

ttr_proxima:
                add  si, TAM_OBST
                dec  cx
                jnz  ttr_obst

                ret  
        TESTAR_TIRO_ROCHA endp

        ;-----------------------------------------------------------
        ; ACHAR_FICHA
        ; Funcao:   procura uma ficha livre na tabela
        ; Entrada:  BX = tabela, CX = quantas fichas
        ; Saida:    BX = ficha livre; CX = 0 se nao tem nenhuma
        ;-----------------------------------------------------------
        ACHAR_FICHA proc
af_procura:
                cmp word ptr [bx+10], 0
                je  af_fim                    ; achou
                add bx, TAM_OBST
                dec cx
                jnz af_procura
af_fim:
                ret
        ACHAR_FICHA endp

        ;-----------------------------------------------------------
        ; TESTAR_TIRO_NAVE
        ; Funcao:   ve se o tiro de cima acertou uma nave
        ; Entrada:  BX = ficha do tiro
        ; Saida:    BX preservado; AX, CX, DX, SI, DI, BP alterados
        ;-----------------------------------------------------------
        TESTAR_TIRO_NAVE proc
                mov  si, offset naves
                mov  cx, MAX_NAVES

ttn_nave:
                cmp  word ptr [si+10], 0
                je   ttn_proxima              ; nave livre
                call COLIDIU
                cmp  ax, 1
                jne  ttn_proxima              ; nao encostou

                ; acertou: somem o tiro e a nave
                mov  word ptr [bx+10], 0
                mov  word ptr [si+10], 0
                add  score, PONTOS_NAVE

                push bx
                mov  bx, si                   ; APAGAR_OBJETO usa BX
                call APAGAR_OBJETO
                call DESENHAR_STATUS
                pop  bx
                ret  

ttn_proxima:
                add  si, TAM_OBST             ; proxima nave
                dec  cx
                jnz  ttn_nave

                ret  
        TESTAR_TIRO_NAVE endp

        ;-----------------------------------------------------------
        ; COLIDIU
        ; Funcao:   ve se dois objetos estao se encostando
        ; Entrada:  BX = ficha A, SI = ficha B
        ; Saida:    AX = 1 se encostam, 0 se nao; DX alterado
        ;-----------------------------------------------------------
        COLIDIU proc
                ; 1) direita de A > esquerda de B?
                mov  ax, [bx]
                add  ax, [bx+4]
                cmp  ax, [si]
                jbe  colidiu_nao

                ; 2) direita de B > esquerda de A?
                mov  ax, [si]
                add  ax, [si+4]
                cmp  ax, [bx]
                jbe  colidiu_nao

                ; 3) base de A > topo de B?
                mov  ax, [bx+6]
                mov  dx, LARGURA
                mul  dx                  ; AX = altura * 320
                add  ax, [bx+2]
                cmp  ax, [si+2]
                jbe  colidiu_nao

                ; 4) base de B > topo de A?
                mov  ax, [si+6]
                mov  dx, LARGURA
                mul  dx                  ; AX = altura * 320
                add  ax, [si+2]
                cmp  ax, [bx+2]
                jbe  colidiu_nao

                mov ax, 1
                ret

colidiu_nao:
                mov ax, 0
                ret

        COLIDIU endp

        ;-----------------------------------------------------------
        ; MOVER_TIROS
        ; Funcao:   sobe os tiros do canhao de cima
        ; Entrada:  tiros
        ; Saida:    AX, BX, CX, DX, SI, DI, BP alterados
        ;-----------------------------------------------------------
        MOVER_TIROS proc
                mov  bx, offset tiros
                mov  cx, MAX_TIROS

mt_ficha:
                push cx                       ; as rotinas mudam o CX
                cmp  word ptr [bx+10], 0
                je   mt_proxima               ; tiro livre

                call APAGAR_ARRASTADO

                cmp  word ptr [bx+2], (LINHA_TOPO+VEL_TIRO)*LARGURA
                jae  mt_sobe
                mov  word ptr [bx+10], 0      ; chegou no topo
                jmp  mt_proxima

mt_sobe:
                sub  word ptr [bx+2], VEL_TIRO*LARGURA

                ; nao deixa o tiro metade no ceu e metade na montanha
                cmp  word ptr [bx+2], Y_MONT_TOPO*LARGURA
                jae  mt_desenha
                cmp  word ptr [bx+2], (Y_MONT_TOPO-ALT_TIRO)*LARGURA
                jb   mt_desenha
                mov  word ptr [bx+2], (Y_MONT_TOPO-ALT_TIRO)*LARGURA

mt_desenha:
                call TESTAR_TIRO_NAVE
                cmp  word ptr [bx+10], 0
                je   mt_proxima               ; acertou, nao desenha
                call DESENHAR_OBJETO

mt_proxima:
                pop  cx
                add  bx, TAM_OBST
                dec  cx
                jnz  mt_ficha

                ret  
        MOVER_TIROS endp

        ;-----------------------------------------------------------
        ; CRIAR_TIRO
        ; Funcao:   cria os dois tiros do jipe
        ; Entrada:  jipe_jogo
        ; Saida:    tiros novos em tiros e tiros_f; AX, BX, CX alterados
        ;-----------------------------------------------------------
        CRIAR_TIRO proc
                ; tiro de cima
                mov  bx, offset tiros
                mov  cx, MAX_TIROS

                call ACHAR_FICHA
                cmp  cx, 0
                je   ct_frente                ; sem ficha, tenta o da frente

                mov  ax, [jipe_jogo]
                add  ax, TIRO_X
                mov  [bx], ax

                mov  ax, [jipe_jogo+2]
                sub  ax, ALT_TIRO*LARGURA     ; logo acima do jipe
                mov  [bx+2], ax

                mov  word ptr [bx+4], LARG_TIRO
                mov  word ptr [bx+6], ALT_TIRO
                mov  word ptr [bx+8], offset tiro_cima
                mov  word ptr [bx+10], 1

ct_frente:
                ; tiro da frente
                mov  bx, offset tiros_f
                mov  cx, MAX_TIROS
                call ACHAR_FICHA
                cmp  cx, 0
                je   ct_fim                   ; sem ficha livre

                mov  ax, [jipe_jogo]
                add  ax, LARG_JIPE            ; sai da ponta do jipe
                mov  [bx], ax

                mov  ax, [jipe_jogo+2]
                add  ax, TIRO_F_Y*LARGURA
                mov  [bx+2], ax

                mov  word ptr [bx+4], LARG_TIRO_F
                mov  word ptr [bx+6], ALT_TIRO_F
                mov  word ptr [bx+8], offset tiro_frente
                mov  word ptr [bx+10], 1
                mov  word ptr [bx+14], 0      ; ainda nao andou

ct_fim:
                ret  
        CRIAR_TIRO endp

        ;-----------------------------------------------------------
        ; MOVER_TIROS_F
        ; Funcao:   anda com os tiros do canhao da frente
        ; Entrada:  tiros_f
        ; Saida:    AX, BX, CX, DX, SI, DI, BP alterados
        ;-----------------------------------------------------------
        MOVER_TIROS_F proc
                mov  bx, offset tiros_f
                mov  cx, MAX_TIROS

mf_ficha:
                push cx                       ; as rotinas mudam o CX
                cmp  word ptr [bx+10], 0
                je   mf_proxima               ; tiro livre

                call APAGAR_ARRASTADO

                cmp  word ptr [bx+14], ALCANCE_F
                jb   mf_anda                  ; ainda tem alcance

                mov  word ptr [bx+10], 0
                mov  rocha_ferida, 0          ; errou, perde a sequencia
                jmp  mf_proxima

mf_anda:
                add  word ptr [bx], VEL_TIRO_F
                add  word ptr [bx+14], VEL_TIRO_F ; quanto ja andou

                call TESTAR_TIRO_ROCHA
                cmp  word ptr [bx+10], 0
                je   mf_proxima               ; acertou, nao desenha
                call DESENHAR_OBJETO

mf_proxima:
                pop  cx
                add  bx, TAM_OBST
                dec  cx
                jnz  mf_ficha

                ret  
        MOVER_TIROS_F endp

        ;-----------------------------------------------------------
        ; GERAR_NAVES
        ; Funcao:   cria um grupo novo quando nao tem nave na tela
        ; Entrada:  naves
        ; Saida:    1 a 3 fichas preenchidas; AX, BX, CX, DX, SI, DI, BP alterados
        ;-----------------------------------------------------------
        GERAR_NAVES proc
                ; se ainda tem nave, nao cria outro grupo
                mov  bx, offset naves
                mov  cx, MAX_NAVES

gn_procura:
                cmp  word ptr [bx+10], 0
                jne  gn_fim
                add  bx, TAM_OBST
                dec  cx
                jnz  gn_procura

                ; sorteia o tipo do grupo
                mov  bp, TIPOS_NAVE
                call SORTEAR
                mov  si, dx
                shl  si, 1                    ; cada endereco tem 2 bytes
                mov  si, [tab_nave+si]

                ; sorteia quantas naves
                mov  bp, MAX_NAVES
                call SORTEAR
                mov  cx, dx
                inc  cx                       ; de 0-2 para 1-3

                mov  bx, offset naves
                mov  di, NAVE_X_MIN           ; DI = comeco da vaga

gn_cria:
                ; sorteia o x dentro da vaga
                mov  bp, NAVE_X_QTD
                call SORTEAR
                add  dx, di
                mov  [bx], dx  

                ; sorteia a linha
                mov  bp, NAVE_Y_QTD
                call SORTEAR
                add  dx, NAVE_Y_MIN
                mov  ax, LARGURA
                mul  dx                       ; AX = linha * 320
                mov  [bx+2], ax

                mov  word ptr [bx+4], LARG_NAVE
                mov  word ptr [bx+6], ALT_NAVE
                mov  [bx+8], si
                mov  word ptr [bx+10], 1
                mov  word ptr [bx+12], TIPO_NAVE

                add  di, NAVE_VAGA            ; proxima vaga
                add  bx, TAM_OBST
                dec  cx
                jnz  gn_cria

gn_fim:
                ret  
        GERAR_NAVES endp

        ;-----------------------------------------------------------
        ; SORTEAR
        ; Funcao:   sorteia um numero de 0 ate BP-1
        ; Entrada:  BP = limite
        ; Saida:    DX = numero sorteado; AX alterado
        ;-----------------------------------------------------------
        SORTEAR proc
                call RANDOM
                xor  dx, dx
                div  bp                       ; o resto fica no DX
                ret  
        SORTEAR endp

        ;-----------------------------------------------------------
        ; PERDER_VIDA
        ; Funcao:   tira uma vida e volta o jipe pro comeco
        ; Entrada:  vidas, jipe_jogo
        ; Saida:    vidas e jipe_jogo atualizados; AX, BX, CX, DX, SI, DI, BP alterados
        ;-----------------------------------------------------------
        PERDER_VIDA proc
                dec  vidas

                mov  bx, offset obstaculos
                mov  cx, MAX_OBST
                call LIMPAR_OBSTACULOS

                mov  bx, offset tiros_n
                mov  cx, MAX_TIROS_N
                call   LIMPAR_OBSTACULOS

                ; jipe volta pro comeco
                mov  word ptr [jipe_jogo], X_INICIAL_JIPE
                mov  word ptr [jipe_jogo+2], Y_JIPE*LARGURA
                mov  pulo_fase, 0 

                call DESENHAR_STATUS

                ret  
        PERDER_VIDA endp

        ;-----------------------------------------------------------
        ; LIMPAR_OBSTACULOS
        ; Funcao:   apaga da tela e libera as fichas de uma tabela
        ; Entrada:  BX = tabela, CX = quantas fichas
        ; Saida:    distancias zeradas; AX, BX, CX, DX, SI, DI alterados
        ;-----------------------------------------------------------
        LIMPAR_OBSTACULOS proc
limpar_ficha:
                push cx                       ; APAGAR_OBJETO muda o CX
                cmp  word ptr [bx+10], 0
                je   limpar_proxima           ; nao ta na tela
                call APAGAR_OBJETO
                mov  word ptr [bx+10], 0

limpar_proxima:
                pop  cx
                add  bx, TAM_OBST
                dec  cx
                jnz  limpar_ficha

                ; recomeca a contagem de distancia
                mov  dist, 0
                mov  rocha_feita, 1
                mov  prox_cratera, DIST_MIN
                mov  ponto_rocha, ROCHA_MIN

                ret  
        LIMPAR_OBSTACULOS endp

        ;-----------------------------------------------------------
        ; TESTAR_OBSTACULOS
        ; Funcao:   ve se o jipe bateu ou passou dos obstaculos
        ; Entrada:  obstaculos, jipe_jogo, pulo_fase
        ; Saida:    score e vidas atualizados; AX, BX, CX, DX, SI, DI, BP alterados
        ;-----------------------------------------------------------
        TESTAR_OBSTACULOS proc
                mov  bx, offset obstaculos
                mov  cx, MAX_OBST

testar_ficha:
                push cx                       ; as rotinas mudam o CX
                cmp  word ptr [bx+10], 0
                je   testar_proxima           ; ficha livre

                ; SI e DX = lados do meio do jipe
                mov  si, [jipe_jogo]
                add  si, MARGEM_JIPE
                mov  dx, [jipe_jogo]
                add  dx, LARG_JIPE - MARGEM_JIPE

                mov  ax, word ptr [bx] 
                add  ax, word ptr [bx+4] 
                cmp  ax, si
                jbe  testar_passou            ; ficou pra tras

                cmp  word ptr [bx], dx
                jae  testar_proxima           ; ainda nao chegou

                cmp  pulo_fase, 0
                jne  testar_proxima           ; jipe ta no ar, nao bateu

                call PERDER_VIDA
                pop  cx                       ; tira da pilha antes do ret
                ret  

testar_passou:
                cmp  word ptr [bx+14], 0
                jne  testar_proxima           ; ja pontuou

                mov  word ptr [bx+14], 1
                add  score, PONTOS_OBST

                push bx
                call DESENHAR_STATUS
                pop  bx

testar_proxima:
                pop  cx
                add  bx, TAM_OBST
                dec  cx
                jnz  testar_ficha

                ret  
        TESTAR_OBSTACULOS endp

        ;-----------------------------------------------------------
        ; GERAR_OBSTACULOS
        ; Funcao:   cria crateras e rochas conforme o chao anda
        ; Entrada:  dist, prox_cratera, ponto_rocha
        ; Saida:    dist atualizada; AX, BX, CX, DX, SI alterados
        ;-----------------------------------------------------------
        GERAR_OBSTACULOS proc
                add  dist, VEL_CHAO

                ; uma rocha entre cada duas crateras
                cmp  rocha_feita, 1
                je   gerar_cratera
                mov  ax, dist
                cmp  ax, ponto_rocha
                jb   gerar_cratera            ; ainda nao chegou no ponto
                mov  cx, TIPO_ROCHA
                call CRIAR_OBSTACULO
                mov  rocha_feita, 1

gerar_cratera:
                mov  ax, dist
                cmp  ax, prox_cratera
                jb   gerar_fim                ; ainda nao andou o bastante
                mov  cx, TIPO_CRATERA
                call CRIAR_OBSTACULO

                ; sorteia as proximas distancias
                mov  dist, 0
                mov  rocha_feita, 0

                call RANDOM
                xor  dx, dx
                mov  cx, DIST_EXTRA
                div  cx
                add  dx, DIST_MIN
                mov  prox_cratera, dx

                call RANDOM
                xor  dx, dx
                mov  cx, ROCHA_EXTRA
                div  cx
                add  dx, ROCHA_MIN
                mov  ponto_rocha, dx

gerar_fim:
                ret  
        GERAR_OBSTACULOS endp

        ;-----------------------------------------------------------
        ; CRIAR_OBSTACULO
        ; Funcao:   cria uma cratera ou rocha na borda direita, numa ficha livre
        ;           da tabela (o modelo do bitmap e sorteado)
        ; Entrada:  CX = tipo (TIPO_CRATERA ou TIPO_ROCHA)
        ; Saida:    ficha preenchida (se havia uma livre); AX, BX, CX, DX, SI alterados
        ;-----------------------------------------------------------
        CRIAR_OBSTACULO proc
                mov  si, cx                   ; guarda o tipo

                mov  bx, offset obstaculos
                mov  cx, MAX_OBST

criar_procura:
                cmp  word ptr [bx+10], 0
                je   criar_achou              ; ficha livre
                add  bx, TAM_OBST
                dec  cx
                jnz  criar_procura
                ret  

criar_achou:
                ; ficha reaproveitada nao pode nascer ferida
                cmp  rocha_ferida, bx
                jne  criar_preenche
                mov  rocha_ferida, 0

criar_preenche:
                mov  word ptr [bx+10], 1
                mov  [bx+12], si
                mov  word ptr [bx+14], 0

                cmp  si, TIPO_CRATERA
                jne  criar_rocha

                mov  word ptr [bx], X_SURGE_CRATERA
                mov  word ptr [bx+2], Y_CHAO * LARGURA
                mov  word ptr [bx+4], LARG_CRATERA
                mov  word ptr [bx+6], ALT_CRATERA
                call RANDOM
                xor  dx, dx
                mov  si, TIPOS_CRATERA
                div  si
                mov  si, dx
                shl  si, 1                    ; cada endereco tem 2 bytes
                mov  ax, [tab_cratera + si]
                mov  [bx+8], ax
                ret  

criar_rocha:
                mov  word ptr [bx], X_SURGE_ROCHA
                mov  word ptr [bx+2], (Y_CHAO - ALT_ROCHA) * LARGURA
                mov  word ptr [bx+4], LARG_ROCHA
                mov  word ptr [bx+6], ALT_ROCHA
                call RANDOM
                xor  dx, dx
                mov  si, TIPOS_ROCHA
                div  si
                mov  si, dx
                shl  si, 1                    ; cada endereco tem 2 bytes
                mov  ax, [tab_rocha + si]
                mov  [bx+8], ax
                ret  
        CRIAR_OBSTACULO endp

        ;-----------------------------------------------------------
        ; MOVER_OBSTACULOS
        ; Funcao:   anda com os objetos da tabela para a esquerda
        ; Entrada:  BX = tabela, CX = quantas fichas, vel_atual = px por frame
        ; Saida:    fichas atualizadas; AX, BX, CX, DX, SI, DI, BP alterados
        ;-----------------------------------------------------------
        MOVER_OBSTACULOS proc
mover_ficha:
                push  cx                      ; as rotinas mudam o CX

                cmp  word ptr [bx+10], 0
                je   mover_proxima            ; ficha livre

                cmp  word ptr [bx+12], TIPO_ROCHA
                jne  mover_apaga_cratera
                call  APAGAR_ARRASTADO        ; a rocha e arrastada pelo relevo
                jmp  mover_borda
mover_apaga_cratera:
                call  APAGAR_OBJETO

mover_borda:
                mov  ax, vel_atual
                cmp  word ptr [bx], ax
                ja   mover_anda
                mov  word ptr [bx+10], 0      ; saiu pela esquerda
                cmp  word ptr [bx+12], TIPO_NAVE
                je   mover_proxima          ; nave nao da ponto ao sair
                cmp  word ptr [bx+14], 0
                jne  mover_proxima          ; ja pontuou
                add  score, PONTOS_OBST
                push bx
                call DESENHAR_STATUS
                pop  bx
                jmp  mover_proxima

mover_anda:
                mov  ax, vel_atual
                sub  word ptr [bx], ax
                call  DESENHAR_OBJETO

mover_proxima:
                pop  cx
                add  bx, TAM_OBST             ; proxima ficha
                dec  cx
                jnz  mover_ficha
                ret  

        MOVER_OBSTACULOS endp

        ;-----------------------------------------------------------
        ; DESENHAR_COLUNA_RELEVO
        ; Funcao:   desenha um pedaco vertical de uma coluna do relevo, sobrepondo
        ;           os morros (na frente) as montanhas (atras)
        ; Entrada:  DI = coluna na tela (0 a 319), BX = coluna nos bitmaps (0 a 255),
        ;           DX = linha inicial dentro do relevo (0 = linha 100 da tela),
        ;           CX = quantas linhas desenhar
        ; Saida:    AX, BX, CX, DX, SI, DI alterados
        ;-----------------------------------------------------------
        DESENHAR_COLUNA_RELEVO proc
                mov  ah, dl
                mov  al, 0                      ; AX = linha inicial * 256 (pulo dentro dos bitmaps)
                mov  si, offset montanha
                add  si, bx
                add  si, ax                     ; SI = montanha[linha][coluna]
                add  bx, offset morro - OFF_MORRO*TAM_RELEVO
                add  bx, ax                     ; BX = morro[linha - OFF_MORRO][coluna]
                push dx
                mov  ax, LARGURA
                mul  dx                         ; AX = linha inicial * 320 (o MUL estraga o DX)
                pop  dx
                add  di, ax
                add  di, Y_MONT_TOPO * LARGURA  ; DI = pixel de cima na tela
col_pixel:
                mov  al, K                      ; padrao: preto
                cmp  dx, ALT_MONT
                jae  col_morro                  ; abaixo das montanhas: nao tem montanha
                mov  al, [si]                   ; cor da montanha
col_morro:
                cmp  dx, OFF_MORRO
                jb   col_pinta                  ; acima dos morros: fica a montanha
                mov  ah, [bx]                   ; cor do morro
                cmp  ah, K
                je   col_pinta                  ; K no morro = transparente: fica a montanha
                mov  al, ah                     ; morro na frente
col_pinta:
                mov  es:[di], al
                add  si, TAM_RELEVO             ; desce 1 linha nos bitmaps
                add  bx, TAM_RELEVO
                add  di, LARGURA                ; desce 1 linha na tela
                inc  dx
                dec  cx
                jnz  col_pixel
                ret  
        DESENHAR_COLUNA_RELEVO endp

        ;-----------------------------------------------------------
        ; RESTAURAR_FUNDO
        ; Funcao:   redesenha o relevo no retangulo ocupado por um objeto
        ;           (usado para apagar objetos que estao na frente das montanhas)
        ; Entrada:  BX = endereco da ficha do objeto (precisa estar dentro do relevo)
        ; Saida:    AX, CX, DX, SI, DI alterados; BX preservado
        ;-----------------------------------------------------------
        RESTAURAR_FUNDO proc
                push bx
                mov  ax, [bx+2]                 ; linha * LARGURA
                xor  dx, dx
                mov  cx, LARGURA
                div  cx                         ; AX = linha (y) do objeto
                sub  ax, Y_MONT_TOPO
                mov  rf_lin, ax                 ; linha dentro do relevo
                mov  ax, [bx+6]
                mov  rf_alt, ax
                mov  ax, [bx+4]
                mov  rf_cont, ax
                mov  ax, [bx]
                mov  rf_x, ax
rf_coluna:
                ; coluna nos bitmaps = (x + relevo_prox - 320) AND 255
                mov  bx, rf_x
                add  bx, relevo_prox
                sub  bx, LARGURA
                and  bx, TAM_RELEVO - 1
                mov  di, rf_x
                mov  dx, rf_lin
                mov  cx, rf_alt
                call DESENHAR_COLUNA_RELEVO
                inc  rf_x
                dec  rf_cont
                jnz  rf_coluna
                pop  bx
                ret  
        RESTAURAR_FUNDO endp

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
                mov  dx, 0
                mov  cx, ALT_RELEVO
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

                ; desenhar coracoes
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
                shl  bx, 1                    ; cada endereco tem 2 bytes
                mov  si, word ptr [tab_coracao+bx]
                mov  di, POS_CORACAO
                mov  dx, LARG_CORACAO
                mov  bx, ALT_CORACAO
                call     DESENHAR_SPRITE

status_relogio:
                ; desenha o relogio e o tempo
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
                mov  dl, COLUNA_TEMPO
                mov  bl, W
                call     ESCREVER_TEXTO

                ret  
        DESENHAR_STATUS endp

        ;-----------------------------------------------------------
        ; DESENHAR_SPRITE
        ; Funcao:   desenha um bitmap na tela; pixels K (preto) sao transparentes
        ;           (nao sao pintados, o fundo continua aparecendo)
        ; Entrada:  SI = bitmap, DI = posicao, DX = largura, BX = altura
        ; Saida:    AL, BX = 0, CX = 0, DI e SI alterados
        ;-----------------------------------------------------------
        DESENHAR_SPRITE proc
desenhar_sprite:
                mov   cx, dx
ds_pixel:
                lodsb                           ; AL = [SI], SI = SI + 1
                cmp   al, K
                je    ds_pula                    ; preto = transparente
                mov   es:[di], al
ds_pula:
                inc   di
                dec   cx
                jnz   ds_pixel
                add   di, LARGURA
                sub   di, dx                  ; comeco da proxima linha
                dec   bx
                jnz   desenhar_sprite
                ret   
        DESENHAR_SPRITE endp

        ;-----------------------------------------------------------
        ; DESENHAR_RETANGULO
        ; Funcao:   DESENHA UM RETANGULO NA TELA
        ; Entrada:  AL = COR, DI = POSICAO, DX = LARGURA SPRITE, BX = ALTURA SPRITE
        ; Saida:    CX = 0, BX = 0, DI alterado
        ;-----------------------------------------------------------
        DESENHAR_RETANGULO proc
desenhar_retangulo:
                mov CX, dx
                rep stosb
                add di, LARGURA
                sub di, dx                    ; comeco da proxima linha

                dec bx
                jnz desenhar_retangulo

                ret
        DESENHAR_RETANGULO endp

        ;-----------------------------------------------------------
        ; ESPERAR
        ; Funcao:   ESPERA X TICKS
        ; Entrada:  BX = TICKS
        ; Saida:    AX, DX, AH, CX alterados
        ;-----------------------------------------------------------
        ESPERAR proc
                mov ah, 00h
                int 1Ah
                mov tick_inicial, dx

esperar_rotina:
                mov ah, 00h
                int 1Ah
                mov ax, dx
                sub ax, tick_inicial          ; quantos ticks ja passaram

                cmp ax, bx
                jb  esperar_rotina

                ret
        ESPERAR endp

        ;-----------------------------------------------------------
        ; MOVER_DIREITA
        ; Funcao:   MOVE SPRITE PARA DIREITA 1px
        ; Entrada:  BX = ALTURA, DX = LARGURA, DI = POSICAO, SI = SPRITE
        ; Saida:    DI, SI, BX, CX e AL alterados
        ;-----------------------------------------------------------
        MOVER_DIREITA proc
                ; DESENHAR_RETANGULO muda esses
                push bx
                push dx
                push di

                ; apaga o sprite
                mov  al, K
                call DESENHAR_RETANGULO

                pop  di
                pop  dx
                pop  bx

                inc  di                       ; 1 px pra direita

                call DESENHAR_SPRITE

                ret  
        MOVER_DIREITA endp

        ;-----------------------------------------------------------
        ; ESCREVER_TEXTO
        ; Funcao:   ESCREVE TEXTO NA TELA
        ; Entrada:  BP = ENDERECO TEXTO, CX = TAMANHO, DH = LINHA, DL = COLUNA, BL = COR
        ; Saida:    AX, AH, AL, BH alterados
        ;-----------------------------------------------------------
        ESCREVER_TEXTO proc
                push es

                ; o texto fica no segmento de dados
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
        ; Funcao:   PINTA A TELA TODA DE PRETO
        ; Entrada:  AL = COR
        ; Saida:    CX = 0, DI alterado
        ;-----------------------------------------------------------
        LIMPA_TELA proc
                mov di, 0*LARGURA+0
                mov cx, LARGURA*ALTURA
                rep stosb
                ret
        LIMPA_TELA endp

        ;-----------------------------------------------------------
        ; ESCREVER_LINHAS
        ; Funcao:   ESCREVE TEXTO COM MAIS DE UMA LINHA NA TELA
        ; Entrada:  BP = ENDERECO TEXTO, CX = TAMANHO, DH = LINHA, DL = COLUNA, BL = COR, SI = LINHAS
        ; Saida:    AX, AH, AL, BH, BP, SI, DH alterados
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

        ;-----------------------------------------------------------
        ; DESENHAR_OBJETO
        ; Funcao:   desenha o objeto da ficha
        ; Entrada:  BX = ficha
        ; Saida:    BX preservado; AX, CX, DX, SI, DI alterados
        ;-----------------------------------------------------------
        DESENHAR_OBJETO proc
                push bx
                ; DI = linha + x
                mov  di, [bx+2]
                add  di, [bx]
                mov  dx, [bx+4]
                mov  si, [bx+8]
                mov  bx, [bx+6]
                call DESENHAR_SPRITE
                pop  bx

                ret  
        DESENHAR_OBJETO endp

        ;-----------------------------------------------------------
        ; APAGAR_OBJETO
        ; Funcao:   apaga um objeto: no ceu pinta de preto; na frente do relevo
        ;           redesenha as montanhas/morros que estavam atras dele
        ; Entrada:  BX = endereco da ficha do objeto
        ; Saida:    AX, CX, DX, SI, DI alterados; BX preservado
        ;-----------------------------------------------------------
        APAGAR_OBJETO proc
                cmp  word ptr [bx+2], Y_MONT_TOPO * LARGURA
                jb   apagar_ceu                 ; acima da linha 100: ceu
                cmp  word ptr [bx+2], Y_CHAO * LARGURA
                jae  apagar_chao                ; linha 193 ou mais: chao
                call RESTAURAR_FUNDO            ; no meio: na frente do relevo
                ret  
apagar_ceu:
                mov  al, K                      ; ceu = preto
                jmp  apagar_retangulo
apagar_chao:
                mov  al, Y                      ; chao = amarelo
apagar_retangulo:
                push bx
                mov  di, [bx+2]
                add  di, [bx]
                mov  dx, [bx+4]
                mov  bx, [bx+6]
                call DESENHAR_RETANGULO         ; usa a cor que ficou no AL
                pop  bx
                ret  
        APAGAR_OBJETO endp

        ;-----------------------------------------------------------
        ; APAGAR_ARRASTADO
        ; Funcao:   apaga um objeto que a rolagem arrastou 1 px
        ; Entrada:  BX = ficha
        ; Saida:    BX preservado; AX, CX, DX, SI, DI alterados
        ;-----------------------------------------------------------
        APAGAR_ARRASTADO proc
                cmp  word ptr [bx], 0
                je   apagar_normal            ; ja ta na borda

                ; pega 1 px a mais na esquerda
                dec  word ptr [bx]
                inc  word ptr [bx+4]

                call   APAGAR_OBJETO

                ; volta a ficha como tava
                inc  word ptr [bx]
                dec  word ptr [bx+4]
                ret  

apagar_normal:
                call   APAGAR_OBJETO
                ret  
        APAGAR_ARRASTADO endp

        ;-----------------------------------------------------------
        ; ATUALIZAR_PULO
        ; Funcao:   avanca o pulo trapezoidal 1 frame (sobe, fica no topo, desce)
        ;           so muda a linha do jipe na ficha; quem desenha e o laco do jogo
        ; Entrada:  pulo_fase, pulo_cont, jipe_jogo
        ; Saida:    pulo_fase, pulo_cont e linha do jipe atualizados
        ;-----------------------------------------------------------
        ATUALIZAR_PULO proc
                cmp  pulo_fase, 0
                je  pulo_fim                 ; no chao: nada a fazer


                cmp  pulo_fase, 1
                je  pulo_subindo
                cmp  pulo_fase, 2
                je  pulo_no_topo
                ; senao, fase 3: descendo

pulo_descendo:
                add  word ptr [jipe_jogo+2], PULO_VEL*LARGURA
                dec  pulo_cont
                jnz  pulo_desenha
                mov  pulo_fase, 0             ; chegou no chao
                jmp  pulo_desenha
pulo_subindo:
                sub  word ptr [jipe_jogo+2], PULO_VEL*LARGURA
                dec  pulo_cont
                jnz  pulo_desenha
                mov  pulo_fase, 2             ; chegou no topo
                mov  pulo_cont, PULO_TOPO
                jmp  pulo_desenha
pulo_no_topo:
                dec  pulo_cont
                jnz  pulo_desenha
                mov  pulo_fase, 3             ; comeca a descer
                mov  pulo_cont, PULO_PASSOS
pulo_desenha:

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

        ;-----------------------------------------------------------
        ; ESPERAR_RETRACO
        ; Funcao:   espera o comeco do retraco vertical do monitor
        ;           (momento em que a tela nao esta sendo desenhada)
        ; Entrada:  nenhuma
        ; Saida:    AL, DX alterados
        ;-----------------------------------------------------------
        ESPERAR_RETRACO proc
                mov  dx, 3DAh            ; porta de status da placa de video
retraco_sai:
                in   al, dx              ; le o status
                test al, 8               ; bit 3 = 1 -> esta no retraco
                jnz  retraco_sai         ; se ja esta no meio de um, espera ele acabar
retraco_entra:
                in   al, dx
                test al, 8
                jz   retraco_entra       ; espera o proximo comecar
                ret  
        ESPERAR_RETRACO endp

        ;-----------------------------------------------------------
        ; RANDOM
        ; Funcao:   gera um numero pseudoaleatorio
        ; Entrada:  seed
        ; Saida:    AX = numero sorteado (0 a 255); seed atualizada; DX alterado
        ;-----------------------------------------------------------
        RANDOM proc
                mov ax, seed
                mov dx, 25173                 ; numeros da formula de sorteio
                mul dx

                add ax, 13849
                mov seed, ax
                mov al, ah                    ; a parte alta e mais aleatoria
                mov ah, 0
                ret
        RANDOM endp
        end inicio