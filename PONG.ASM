STACK SEGMENT PARA STACK                 ;segmento de la pila
	DB 100h DUP (' ')                    ;pila de 256 bytes (con 64 no alcanzaba para tantos CALL seguidos)
STACK ENDS                               ;fin del segmento de la pila

DATA SEGMENT PARA 'DATA'                 ;segmento de datos: variables, textos y dibujos

;   Notas: divisor para el timer 8253 = 1193180 / frecuencia. EQU le pone un nombre a un numero (no ocupa memoria)
NOTE_REST EQU 0                              ;silencio
NOTE_A3 EQU 1530h                        ;220 Hz
NOTE_D4 EQU 0FDFh                        ;294 Hz
NOTE_E4 EQU 0E24h                        ;330 Hz
NOTE_F4 EQU 0D59h                        ;349 Hz
NOTE_FS4 EQU 0C99h                       ;370 Hz
NOTE_G4 EQU 0BE4h                        ;392 Hz
NOTE_GS4 EQU 0B39h                       ;415 Hz
NOTE_A4 EQU 0A98h                        ;440 Hz
NOTE_BB4 EQU 0A00h                       ;466 Hz
NOTE_B4 EQU 0970h                        ;494 Hz
NOTE_C5 EQU 08E8h                        ;523 Hz
NOTE_CS5 EQU 0868h                       ;554 Hz
NOTE_D5 EQU 07F0h                        ;587 Hz
NOTE_E5 EQU 0712h                        ;659 Hz
NOTE_F5 EQU 06ACh                        ;698 Hz
NOTE_FS5 EQU 064Ch                       ;740 Hz
NOTE_G5 EQU 05F2h                        ;784 Hz
NOTE_A5 EQU 054Ch                        ;880 Hz
NOTE_B5 EQU 04B8h                        ;988 Hz
NOTE_C6 EQU 0474h                        ;1047 Hz

	WINDOW_WIDTH DW 140h                 ;ancho de la ventana (320 pixeles)
	WINDOW_HEIGHT DW 0C8h                ;alto de la ventana (200 pixeles)
	WINDOW_BOUNDS DW 6                   ;margen para detectar choques un poco antes del borde

	TIME_AUX DB 0                        ;guarda la ultima centesima de segundo, para saber si el tiempo cambio
	GAME_ACTIVE DB 1                     ;el juego esta activo? (1 -> si, 0 -> no (game over))
	EXITING_GAME DB 0                   ;1 = el jugador eligio salir (E en el menu)
	GAME_WON DB 0                        ;1 = vencio al jefe del nivel 5 (gano), 0 = se quedo sin vidas
	CURRENT_SCENE DB 0                   ;escena actual (0 -> menu principal, 1 -> juego)

	TEXT_SCORE DB 'SCORE: 0000','$'      ;texto del puntaje (los 4 digitos los cambia UPDATE_SCORE_TEXT)
	TEXT_SCORE_LABEL DB 'SCORE:','$'   ;arriba: la palabra en gris y los numeros en cian
	TEXT_LEVEL_LABEL DB 'LEVEL:','$'     ;palabra 'LEVEL:' (el numero va aparte en cian)
	TEXT_LEVEL DB 'LEVEL: 1','$'         ;texto del nivel (el digito lo cambia UPDATE_LEVEL_TEXT)
	TEXT_GAME_OVER_TITLE DB 'GAME OVER','$' ;texto con el titulo de la pantalla de game over
	TEXT_YOU_WIN DB 'YOU WIN!','$'       ;titulo cuando se vence al jefe final
	TEXT_GAME_OVER_PLAY_AGAIN DB 'Press R to play again','$' ;texto para volver a jugar
	TEXT_GAME_OVER_MAIN_MENU DB 'Press E to exit to main menu','$' ;texto para volver al menu principal
	TEXT_MAIN_MENU_TITLE DB 'ARKANOID','$'                 ;titulo del menu principal
	TEXT_MAIN_MENU_MOTTO DB 'NO FEAR, NO LIMITS!','$'        ;frase del menu
	TEXT_JOKE_LED DB "They only notice me when I'm on.",'$'     ;chiste del LED (antes del nivel 2). Con comillas dobles porque el texto tiene un apostrofo
	TEXT_JOKE_CAPACITOR DB "Connect me backwards and you'll see.",'$' ;chiste del capacitor (antes del nivel 3)
	TEXT_JOKE_RESISTOR DB "It's not personal... I just resist.",'$' ;chiste de la resistencia (antes del nivel 4)
	TEXT_PRESS_SPACE DB 'PRESS SPACE','$'                         ;para seguir al siguiente nivel

	BALL_ON_PADDLE DB 01h                ;1 = la pelota espera encima de la paleta (se lanza con ESPACIO)
	BALL_X DW 0A0h                       ;posicion X actual (columna) de la pelota
	BALL_Y DW 64h                        ;posicion Y actual (fila) de la pelota
	BALL_PREV_X DW 0                     ;donde estaba la pelota antes de moverse (X)
	BALL_PREV_Y DW 0                     ;donde estaba la pelota antes de moverse (Y)
	BALL_SIZE DW 04h                     ;medida de la pelota (4 -> se pinta de 5 x 5 pixeles)
	BALL_VELOCITY_X DW 03h               ;velocidad X (horizontal) de la pelota
	BALL_VELOCITY_Y DW 04h               ;velocidad Y (vertical) de la pelota

		PADDLE_X DW 8Ch                      ;posicion X de la paleta (140 = mas o menos al centro)
	PADDLE_Y DW 0B4h                     ;posicion Y de la paleta (180 = abajo)
	SCORE DW 0                           ;puntaje (10 puntos por cada bloque roto)
	LIVES DB 3                           ;vidas que le quedan al jugador

	PADDLE_WIDTH DW 28h                  ;ancho de la paleta (40 pixeles)
	PADDLE_HEIGHT DW 04h                 ;alto de la paleta (4 pixeles)
	PADDLE_VELOCITY DW 0Ah               ;cuantos pixeles se mueve con cada tecla (10)

	BRICKS DB 58h DUP (0)                ;los bloques del nivel actual: 0 = vacio, 1 = normal, 2 = irrompible (8 filas x 11 columnas)
	BRICK_COUNT DW 58h                   ;cantidad de lugares para bloques (88 = 8 filas x 11 columnas)
	BRICK_COLUMNS DW 0Bh                 ;bloques en cada fila (11)
	BRICKS_START_X DW 07h                ;X del primer bloque de cada fila (7)
	BRICKS_START_Y DW 1Ch                ;Y de la primera fila (28)
	BRICK_WIDTH DW 19h                   ;ancho de un bloque (25 -> se pintan 26 pixeles)
	BRICK_HEIGHT DW 07h                  ;alto de un bloque (7 -> se pintan 8 pixeles)
	BRICK_STEP_X DW 1Ch                  ;de un bloque al siguiente en X (28 = 26 + 2 de espacio)
	BRICK_STEP_Y DW 0Ch                  ;de una fila a la siguiente en Y (12 = 8 + 4 de espacio)
	BRICK_X DW 0                         ;X del bloque que se esta dibujando o revisando
	BRICK_Y DW 0                         ;Y del bloque que se esta dibujando o revisando
	BRICK_HIT DB 0                       ;1 = en este cuadro la pelota choco con algun bloque (hay que rebotar)
	BRICK_BROKEN DB 0                    ;1 = en este cuadro se rompio algun bloque
	HIT_FROM_TOP DB 0                    ;1 = choco con la parte de arriba o de abajo de un bloque (rebota en Y)
	HIT_FROM_SIDE DB 0                   ;1 = choco con un lado de un bloque (rebota en X)
	BRICKS_LEFT DB 0                     ;bloques normales que quedan (cuando llega a 0, se pasa de nivel)
	CURRENT_LEVEL DB 0                   ;nivel actual (1 a 5)

;   Los niveles: 0 = vacio, 1 = bloque normal (cian), 2 = bloque irrompible (gris), 3 = ladrillo (magenta)
;   El ladrillo aguanta tantos golpes como el numero del nivel: 2 en el nivel 2, 3 en el 3 y 4 en el 4.
;   En BRICKS el ladrillo va de 3 (sano) a 6: cada golpe le suma 1 y le hace una grieta.
;   Cada nivel son 8 filas de 11 bloques (88 bytes) y van uno detras de otro.
;   Las 4 letras miden lo mismo: 9 columnas x 7 filas (columnas 1 a 9, filas 0 a 6).
;   el nivel 1 empieza en LEVELS + 0, el nivel 2 en LEVELS + 88, el nivel 3 en LEVELS + 176...
;   Nivel 1: D
	LEVELS DB 0,1,1,1,1,1,1,0,0,0,0     ; oooooo
	       DB 0,1,0,0,0,0,0,1,0,0,0     ; o     o
	       DB 0,1,0,0,0,0,0,0,1,0,0     ; o      o
	       DB 0,1,0,0,0,0,0,0,0,1,0     ; o       o
	       DB 0,1,0,0,0,0,0,0,1,0,0     ; o      o
	       DB 0,1,0,0,0,0,0,1,0,0,0     ; o     o
	       DB 0,1,1,1,1,1,1,0,0,0,0     ; oooooo
	       DB 0,0,0,0,0,0,0,0,0,0,0
;   Nivel 2: A  (L = ladrillo de 2 golpes)
	       DB 0,0,0,0,0,2,0,0,0,0,0     ;     #
	       DB 0,0,0,0,1,0,1,0,0,0,0     ;    o o
	       DB 0,0,0,3,0,0,0,3,0,0,0     ;   L   L
	       DB 0,0,1,2,2,2,2,2,1,0,0     ;  o#####o
	       DB 0,3,0,0,0,0,0,0,0,3,0     ; L       L
	       DB 0,1,0,0,0,0,0,0,0,1,0     ; o       o
	       DB 0,2,0,0,0,0,0,0,0,2,0     ; #       #
	       DB 0,0,0,0,0,0,0,0,0,0,0
;   Nivel 3: N  (L = ladrillo de 3 golpes)
	       DB 0,3,2,0,0,0,0,0,0,3,0     ; L#      L
	       DB 0,1,0,1,0,0,0,0,0,1,0     ; o o     o
	       DB 0,1,0,0,2,0,0,0,0,1,0     ; o  #    o
	       DB 0,1,0,0,0,3,0,0,0,1,0     ; o   L   o
	       DB 0,1,0,0,0,0,2,0,0,1,0     ; o    #  o
	       DB 0,1,0,0,0,0,0,1,0,1,0     ; o     o o
	       DB 0,3,0,0,0,0,0,0,1,3,0     ; L      oL
	       DB 0,0,0,0,0,0,0,0,0,0,0
;   Nivel 4: I  (L = ladrillo de 4 golpes)
	       DB 0,3,2,1,2,1,2,1,2,3,0     ; L#o#o#o#L
	       DB 0,0,0,0,0,2,0,0,0,0,0     ;     #
	       DB 0,0,0,0,0,1,0,0,0,0,0     ;     o
	       DB 0,0,0,0,0,2,0,0,0,0,0     ;     #
	       DB 0,0,0,0,0,1,0,0,0,0,0     ;     o
	       DB 0,0,0,0,0,2,0,0,0,0,0     ;     #
	       DB 0,2,3,2,1,2,1,2,3,2,0     ; #L#o#o#L#
	       DB 0,0,0,0,0,0,0,0,0,0,0
;   Nivel 5: el jefe final (el chip y el circuito se dibujan aparte). # = irrompibles, o = normales
	       DB 0,0,0,0,0,0,0,0,0,0,0
	       DB 2,2,2,0,0,0,0,0,2,2,2     ;###     ###
	       DB 2,2,2,0,0,0,0,0,2,2,2     ;###     ###
	       DB 1,1,1,0,0,0,0,0,1,1,1     ;ooo     ooo
	       DB 1,1,1,0,0,0,0,0,1,1,1     ;ooo     ooo
	       DB 0,0,0,0,0,0,0,0,0,0,0
	       DB 0,0,0,0,0,0,0,0,0,0,0
	       DB 0,0,0,0,0,0,0,0,0,0,0

;   Dibujos grandes de la pantalla final (caritas y letras grandes)
	BITMAP_X DW 0                        ;X de la esquina de arriba a la izquierda del dibujo
	BITMAP_Y DW 0                        ;Y de la esquina de arriba a la izquierda del dibujo
	BITMAP_WIDTH DW 0                    ;ancho del dibujo (en cuadritos)
	BITMAP_HEIGHT DW 0                   ;alto del dibujo (en cuadritos)
	BITMAP_ROWS_LEFT DW 0                ;filas que faltan por dibujar
	SQUARE_X DW 0                        ;X del cuadrito que se va a pintar
	SQUARE_Y DW 0                        ;Y del cuadrito que se va a pintar
	SQUARE_WIDTH DW 03h                  ;ancho de cada cuadrito en pixeles
	SQUARE_HEIGHT DW 03h                 ;alto de cada cuadrito en pixeles
	BIG_ROW_BITS DB 0                    ;los 8 puntos de la fila de la letra grande (1 bit = 1 punto)
	BIG_ROWS_LEFT DB 0                   ;filas de la letra que faltan (8 en total)
	BIG_COLS_LEFT DB 0                   ;puntos de la fila que faltan (8 en total)

;   Caritas de la pantalla final: X = cuadrito pintado, . = vacio
;   Carita triste (GAME OVER), 23 x 19 cuadritos
	SAD_FACE DB '.......XXXXXXXXX.......'
	          DB '.....XX.........XX.....'
	          DB '....X.............X....'
	          DB '...X...............X...'
	          DB '..X..X...X...X...X..X..'
	          DB '.X....X.X.....X.X....X.'
	          DB '.X.....X.......X.....X.'
	          DB 'X.....X.X.....X.X.....X'
	          DB 'X....X...X...X...X....X'
	          DB 'X.....................X'
	          DB 'X.....................X'
	          DB 'X........XXXXX........X'
	          DB '.X.....XX.....XX.....X.'
	          DB '.X....X.........X....X.'
	          DB '..X..X...........X..X..'
	          DB '...X...............X...'
	          DB '....X.............X....'
	          DB '.....XX.........XX.....'
	          DB '.......XXXXXXXXX.......'
;   Carita con lentes de sol (YOU WIN!), 15 x 15 cuadritos (dibujo de Dany)
	COOL_FACE DB '.....XXXXX.....'
	          DB '...XX.....XX...'
	          DB '..X.........X..'
	          DB '.X...........X.'
	          DB '.X...........X.'
	          DB 'XXXXXXXXXXXXXXX'
	          DB 'X.XX..XXXX..X.X'
	          DB 'X.XXX.X.XXX.X.X'
	          DB 'X..XXX...XXX..X'
	          DB 'X.............X'
	          DB '.X..X........X.'
	          DB '.X...XXXX....X.'
	          DB '..X.........X..'
	          DB '...XX.....XX...'
	          DB '.....XXXXX.....'

;   Componentes pixeleados de las pantallas entre niveles (idea de Dany: un chiste de electronica en cada cambio de nivel)
;   . = vacio, 0 = negro, 1 = cian, 2 = magenta, 3 = blanco (gris claro)
;   LED encendido, 17 x 20 cuadritos
	LED_PICTURE DB '........3........'
	            DB '..3.....3.....3..'
	            DB '...3.........3...'
	            DB '......22222......'
	            DB '.....2222222.....'
	            DB '....223222222....'
	            DB '....232222222....'
	            DB '33..232222222..33'
	            DB '....222222222....'
	            DB '....222222222....'
	            DB '....222222222....'
	            DB '....222222222....'
	            DB '...22222222222...'
	            DB '...22222222222...'
	            DB '......3...3......'
	            DB '......3...3......'
	            DB '......3...3......'
	            DB '......3...3......'
	            DB '..........3......'
	            DB '..........3......'
;   Capacitor electrolitico, 13 x 20 cuadritos (la franja gris con rayitas es el lado negativo)
	CAPACITOR_PICTURE DB '..2.......2..'
	                  DB '...2.....2...'
	                  DB '.............'
	                  DB '...3333333...'
	                  DB '..333333333..'
	                  DB '..111113333..'
	                  DB '..111113003..'
	                  DB '..111113333..'
	                  DB '..111113333..'
	                  DB '..111113003..'
	                  DB '..111113333..'
	                  DB '..111113333..'
	                  DB '..111113003..'
	                  DB '..111113333..'
	                  DB '..111113333..'
	                  DB '..333333333..'
	                  DB '...3333333...'
	                  DB '....3...3....'
	                  DB '....3...3....'
	                  DB '....3........'
;   Resistencia, 25 x 7 cuadritos
	RESISTOR_PICTURE DB '....11211.......11311....'
	                 DB '....11211113121111311....'
	                 DB '....11211113121111311....'
	                 DB '3333112111131211113113333'
	                 DB '....11211113121111311....'
	                 DB '....11211113121111311....'
	                 DB '....11211.......11311....'

;   Sonidos (PC Speaker). Divisor del tono = 1193180 / frecuencia en Hz
	TONE_WALL DW 1530h                   ;220 Hz: grave, rebote en pared o techo
	TONE_PADDLE DW 0A98h                 ;440 Hz: rebote en la paleta
	TONE_BRICK DW 054Ch                  ;880 Hz: agudo, bloque roto
	TONE_LIFE_LOST DW 2A5Fh              ;110 Hz: muy grave, vida perdida
	SOUND_TIMER DB 0                     ;cuantos cuadros le quedan al sonido (0 = silencio)

;   Power-up: cuando quedan 3 bloques cae una capsula que da una VIDA EXTRA
	CAPSULE_ACTIVE DB 0                  ;1 = hay una capsula cayendo
	CAPSULE_X DW 0                       ;posicion X de la capsula
	CAPSULE_Y DW 0                       ;posicion Y de la capsula
	CAPSULE_WIDTH DW 08h                 ;ancho de la capsula (8 -> 9 pixeles; cambia segun el tipo)
	CAPSULE_HEIGHT DW 07h                ;alto de la capsula (7 -> 8 pixeles)
	CAPSULE_SPEED DW 02h                 ;pixeles que baja en cada cuadro
	LIFE_CAPSULE_DROPPED DB 0            ;1 = la capsula ya cayo en este nivel (solo cae una por nivel)
	TONE_POWER_UP DW 0388h               ;1320 Hz: muy agudo, vida extra o nivel terminado

;   Mouse (INT 33h)
	MOUSE_PRESENT DB 0                   ;1 = hay mouse (el driver respondio)
	MOUSE_LAST_X DW 0FFFFh               ;ultima X que dio el mouse (para saber si se movio)

;   Animacion del menu
	WAIT_START DW 0                      ;tick en que empezo la espera
	WAIT_COUNT DW 0                      ;cuantos ticks hay que esperar
	LETTER_DELAY DW 0                    ;ticks de pausa despues de cada letra (0 = sin pausa)
	WORD_DELAY DW 0                      ;ticks de pausa despues de cada palabra (0 = sin pausa)
	TONE_TYPE DW 031Bh                   ;1500 Hz: pitido de maquina de escribir
	MOTTO_COLOR DB 02h                   ;color de la frase: 2 = rosada, 0 = escondida (para el parpadeo)

;   Superpoder de la espada (idea y dibujo de Dany): la pelota se llena de espinas y rompe 2 bloques de un golpe
	CAPSULE_TYPE DB 0                    ;que capsula esta cayendo: 1 = vida extra, 2 = espada, 3 = balas
	SWORD_DROPPED DB 0                   ;1 = la espada ya cayo en este nivel (cae una por nivel)
	SWORD_COUNTDOWN DB 04h               ;bloques que faltan romper para que caiga la espada
	BALL_SPIKY DB 0                      ;1 = la pelota tiene espinas (dura hasta perder una vida o pasar de nivel)
	LAST_HIT_SIDE DB 0                   ;1 = el bloque que se acaba de golpear se golpeo de lado
	BITMAP_XOR DB 0                      ;80h = DRAW_BITMAP dibuja en modo XOR (para la espada que cae)

;   Espada que cae (9 x 14 pixeles): 3 = hoja blanca, 1 = brillo cian, 2 = mango (cafe en el dibujo)
	SWORD_PICTURE DB '....3....'
	              DB '...333...'
	              DB '..33311..'
	              DB '..33311..'
	              DB '..33311..'
	              DB '..33311..'
	              DB '..33311..'
	              DB '..33311..'
	              DB '..33311..'
	              DB '.2222222.'
	              DB '222222222'
	              DB '...222...'
	              DB '...222...'
	              DB '..33333..'

;   Pelota con espinas (5 x 5 pixeles, el mismo tamano que la pelota normal)
	SPIKY_BALL DB '3.3.3'
	           DB '.222.'
	           DB '32223'
	           DB '.222.'
	           DB '3.3.3'

;   Corazon que cae (vida extra), 9 x 8 pixeles: 2 = rosado, 3 = brillo blanco
	HEART_PICTURE DB '.22...22.'
	              DB '2322.2222'
	              DB '232222222'
	              DB '222222222'
	              DB '.2222222.'
	              DB '..22222..'
	              DB '...222...'
	              DB '....2....'


;   ===== Paso 17 =====
	CEILING_Y DW 12h                     ;techo de la zona de juego (18): arriba quedan el puntaje y las vidas
	WAIT_SKIPPABLE DB 01h                ;1 = WAIT_TICKS termina si se presiona una tecla (0 = espera siempre)
	BITMAP_SOLID DB 0                    ;1 = DRAW_BITMAP pinta todo el dibujo con el color de BL
	BRICK_STYLE DB 0                     ;1 = bloques con sombra magenta y brillo (los del menu)
	RANDOM_SEED DW 1234h                 ;numero para el generador "al azar"
	HEARTS_TO_DRAW DB 0                  ;corazones que faltan dibujar arriba
	ONE_LETTER DB ' ','$'                ;texto de una sola letra (para escribir letras grandes una por una)
	DEFEAT_STEP DB 0                     ;contador de la animacion del jefe vencido
	DEFEAT_TONE DW 0                     ;tono que va bajando cuando el jefe se apaga
	KEYCAP_CHARS DW 1                    ;cuantas letras tiene la tecla que se dibuja
	MENU_OPTION DB 0                     ;opcion elegida en el menu: 0 = START, 1 = EXIT

;   Textos nuevos
	TEXT_BOSS DB 'BOSS','$'                                   ;arriba, en el nivel 5
	TEXT_PAUSED DB 'PAUSED','$'                               ;pausa
	TEXT_PAUSE_HELP DB 'P - CONTINUE    Q - MAIN MENU','$'    ;opciones de la pausa
	TEXT_BOSS_TITLE DB 'FINAL BOSS','$'                       ;pantalla antes del nivel 5
	TEXT_BOSS_NAME DB 'THE INTEGRATED CIRCUIT','$' ;nombre del jefe (pantalla antes del nivel 5)
	TEXT_BOSS_QUOTE DB 'I have 24 pins and 0 mercy.','$' ;frase del jefe
	TEXT_DEFEATED_1 DB 'YOU DEFEATED','$'                     ;cuando se vence al jefe
	TEXT_DEFEATED_2 DB 'THE BOSS!','$'   ;segunda linea al vencer al jefe
	TEXT_MENU_START DB 'START GAME','$'  ;opcion 1 del menu
	TEXT_MENU_EXIT DB 'EXIT GAME','$'    ;opcion 2 del menu
	TEXT_KEY_S DB 'S','$'                ;letra de la tecla S
	TEXT_KEY_E DB 'E','$'                ;letra de la tecla E
	TEXT_KEY_A DB 'A','$'                ;letra de la tecla A
	TEXT_KEY_D DB 'D','$'                ;letra de la tecla D
	TEXT_KEY_SPACE DB 'SPACE','$'        ;tecla ESPACIO
	TEXT_KEY_P DB 'P','$'                ;letra de la tecla P
	TEXT_OR_MOUSE DB 'OR MOUSE','$'      ;controles del menu
	TEXT_OR_CLICK DB 'OR CLICK','$'      ;controles del menu
	TEXT_OR_ESC DB 'OR ESC','$'          ;controles del menu
	TEXT_ARROW DB 10h,'$'                                     ;10h = flechita (triangulo) en la tabla de caracteres
	TEXT_MOVE DB 'MOVE','$'              ;que hace la tecla
	TEXT_LAUNCH DB 'LAUNCH','$'          ;que hace la tecla
	TEXT_PAUSE_WORD DB 'PAUSE','$'       ;que hace la tecla

;   Pelota redonda (5 x 5 pixeles): 2 = magenta, 3 = brillo blanco
	BALL_PICTURE DB '.222.'
	             DB '23222'
	             DB '22222'
	             DB '22222'
	             DB '.222.'

;   Corazon chiquito para las vidas de arriba (7 x 6 pixeles)
	HUD_HEART DB '.22.22.'
	          DB '2222222'
	          DB '2222222'
	          DB '.22222.'
	          DB '..222..'
	          DB '...2...'

;   Capsula de las balas (5 x 9 pixeles): una bala con punta blanca
	BULLET_PICTURE DB '..3..'
	               DB '.333.'
	               DB '.333.'
	               DB '.333.'
	               DB '.222.'
	               DB '.222.'
	               DB '.222.'
	               DB '22222'
	               DB '22222'

;   Poder de las balas (nivel 5)
	HAS_GUN DB 0                         ;1 = la paleta tiene caniones y puede disparar
	BULLET_ACTIVE DW 0,0                 ;bala izquierda y bala derecha: 1 = esta volando
	BULLET_X DW 0,0                      ;X de cada bala
	BULLET_Y DW 0,0                      ;Y de cada bala
	BULLET_SPEED DW 06h                  ;pixeles que sube cada bala por cuadro
	BULLET_COL DW 0                      ;columna de la rejilla donde esta la bala
	BULLET_ROW DW 0                      ;fila de la rejilla donde esta la bala
	TONE_SHOOT DW 04A9h                  ;1000 Hz: disparo

;   Jefe final (nivel 5)
	BOSS_ALIVE DB 0                      ;1 = el jefe esta vivo
	BOSS_HP DB 0                         ;vida que le queda
	BOSS_MAX_HP DB 08h                   ;vida al empezar (8 golpes en el nucleo)
	CHIP_X DW 63h                        ;esquina del chip (99, 33): ahi empiezan las patitas de arriba
	CHIP_Y DW 21h                        ;(el cuerpo gris empieza 7 pixeles mas abajo)
	BOSS_X DW 62h                        ;caja de choque del jefe: X = 98 ...
	BOSS_Y DW 13h                        ;... Y = 19 (incluye las pistas de arriba, hasta el marco)
	BOSS_WIDTH DW 79h                    ;ancho (121 -> 122 pixeles: X de 98 a 219)
	BOSS_HEIGHT DW 41h                   ;alto (65 -> 66 pixeles: Y de 19 a 84)
	BOSS_CORE_LEFT DW 81h                ;el nucleo (la ventana de los ojos) va de X = 129 ...
	BOSS_CORE_RIGHT DW 0BCh              ;... a X = 188
	BOSS_FLASH_TIMER DB 0                ;cuadros que le quedan al parpadeo de dano (mientras parpadea no recibe dano)
	GUN_TIMER DW 0                       ;cuadros que faltan para que el jefe suelte la capsula de las balas
	BOLT_TIMER DW 0                      ;cuadros que faltan para el siguiente rayo
	BOLT_ACTIVE DW 3 DUP (0)             ;3 rayos: 1 = esta cayendo
	BOLT_X DW 3 DUP (0)                  ;X de cada rayo
	BOLT_Y DW 3 DUP (0)                  ;Y de cada rayo
	BOLT_SPEED DW 03h                    ;pixeles que baja cada rayo por cuadro
	TONE_ZAP DW 0400h                    ;1165 Hz: el chip dispara un rayo
	PIN_X DW 0                           ;X de la patita que se esta dibujando
	BOARD_ON DB 0                        ;1 = hay circuito de fondo (nivel 5)
	RECT_ORIGIN_X DW 0                   ;DRAW_RECT_LIST suma esto a cada X (para dibujar el chip donde sea)
	RECT_ORIGIN_Y DW 0                   ;y esto a cada Y
	CLIP_LEFT DW 0                       ;parte de un rectangulo del circuito que hay que pintar
	CLIP_RIGHT DW 0                      ;(sin incluir el borde)
	CLIP_TOP DW 0
	CLIP_BOTTOM DW 0                     ;(sin incluir el borde)
	BOARD_COLOR DB 0                     ;color del rectangulo del circuito
	BOARD_DOTTED DB 0                    ;1 = linea punteada (un pixel si, uno no)
	TONE_BOSS_HIT DW 1F12h               ;150 Hz: golpe al jefe

;   Rectangulos: cantidad y despues X, Y, ancho, alto, color de cada uno
;   El marco (se usa en el menu y en la pantalla del jefe vencido)
	FRAME_RECTS DW 14                    ;cuantos rectangulos tiene la lista
	           DW 1,1,318,1,1, 1,198,318,1,1, 1,1,1,198,1, 318,1,1,198,1          ;marco de afuera (cian)
	           DW 4,4,312,1,1, 4,195,312,1,1, 4,4,1,192,1, 315,4,1,192,1          ;marco de adentro (cian)
	           DW 0,0,5,5,2, 315,0,5,5,2, 0,195,5,5,2, 315,195,5,5,2             ;esquinas (magenta)
	           DW 316,94,4,10,2, 155,196,10,4,2                                  ;marcas a la derecha y abajo
;   Lo demas del menu
	MENU_RECTS DW 9                      ;cuantos rectangulos tiene la lista
	           DW 40,10,80,1,1, 40,13,80,1,1, 200,10,80,1,1, 200,13,80,1,1       ;lineas al lado de ARKANOID
	           DW 84,84,152,36,1, 86,86,148,32,2, 87,87,146,30,0                 ;caja de opciones
	           DW 140,180,41,5,3, 146,181,29,3,1                                 ;paleta de adorno
;   Jefe final: el circuito integrado (dibujo de Dany). Medidas desde la esquina (CHIP_X, CHIP_Y):
;   patitas de arriba Y 0-6, cuerpo gris Y 7-44 (120 de ancho), sombra magenta, patitas de abajo Y 46-51
	CHIP_RECTS DW 8                      ;cuantos rectangulos tiene la lista
	           DW 0,7,120,38,3, 120,8,1,38,2, 1,45,120,1,2                  ;cuerpo gris y su sombra magenta
	           DW 30,17,60,1,2, 30,34,60,1,2, 30,17,1,18,2, 89,17,1,18,2    ;ventana de los ojos (borde magenta)
	           DW 5,39,2,2,0                                               ;punto de la patita 1
;   Muesca del chip (lado izquierdo): 5 x 12
	CHIP_NOTCH DB '.....'
	           DB '222..'
	           DB '0002.'
	           DB '00002'
	           DB '00002'
	           DB '00002'
	           DB '00002'
	           DB '00002'
	           DB '00002'
	           DB '0002.'
	           DB '222..'
	           DB '.....'
;   Ojos enojados: 20 x 9 cada uno (0 = negro, 2 = magenta, 3 = brillo)
	EYE_LEFT DB '0000................'
	         DB '.0000000............'
	         DB '..0.0000000000......'
	         DB '..0...22222200000...'
	         DB '...0.2223222...000..'
	         DB '...0..22222....00...'
	         DB '....0.........00....'
	         DB '.....000....000.....'
	         DB '........0000........'
;   (el derecho es el izquierdo al reves)
	EYE_RIGHT DB '................0000'
	          DB '............0000000.'
	          DB '......0000000000.0..'
	          DB '...00000222222...0..'
	          DB '..000...2223222.0...'
	          DB '...00....22222..0...'
	          DB '....00.........0....'
	          DB '.....000....000.....'
	          DB '........0000........'
;   Rayo que dispara el chip: 7 x 11
	BOLT_PICTURE DB '.....2.'
	             DB '....232'
	             DB '...232.'
	             DB '..2332.'
	             DB '.222322'
	             DB '..2332.'
	             DB '..232..'
	             DB '.232...'
	             DB '.23....'
	             DB '232....'
	             DB '.2.....'

;   Ladrillo (26 x 8): 2 = magenta, 3 = gris (la mezcla entre ladrillos)
	LADRILLO_PICTURE DB '22222222322222222232222222'
	                 DB '22222222322222222232222222'
	                 DB '22222222322222222232222222'
	                 DB '33333333333333333333333333'
	                 DB '22232222222223222222222322'
	                 DB '22232222222223222222222322'
	                 DB '22232222222223222222222322'
	                 DB '22232222222223222222222322'
;   Grietas (26 x 8, 0 = negro): se dibujan una encima de otra, una por cada golpe. Van seguidas en memoria
	CRACK_1          DB '....0.....................'
	                 DB '....00....................'
	                 DB '.....0....................'
	                 DB '......0...................'
	                 DB '......00..................'
	                 DB '.......0..................'
	                 DB '......0...................'
	                 DB '..........................'
	CRACK_2          DB '..............0...........'
	                 DB '.............0............'
	                 DB '.............00...........'
	                 DB '............0.............'
	                 DB '...........00.............'
	                 DB '............0.............'
	                 DB '...........0..............'
	                 DB '..........0...............'
	CRACK_3          DB '......................0...'
	                 DB '.....................00...'
	                 DB '.....................0....'
	                 DB '....................0.....'
	                 DB '....................00.0..'
	                 DB '.....................000..'
	                 DB '......................0...'
	                 DB '......................0...'
	LADRILLO_CRACKS DB 0                 ;grietas que faltan por dibujar
	CRACK_POINTER DW 0                   ;donde empieza la siguiente grieta

;   Circuito de fondo del nivel 5: X, Y, ancho, alto, color, punteada (1 = un pixel si, uno no)
	BOARD_RECTS DW 122                   ;cuantos rectangulos tiene la lista
;   marco: arriba, abajo, izquierda y derecha (cian, gris, cian)
	           DW 0,16,320,1,1,0, 0,17,320,1,3,0, 0,18,320,1,1,0, 0,197,320,1,1,0
	           DW 0,198,320,1,3,0, 0,199,320,1,1,0, 0,16,1,184,1,0, 1,16,1,184,3,0
	           DW 2,16,1,184,1,0, 317,16,1,184,1,0, 318,16,1,184,3,0, 319,16,1,184,1,0
;   esquinas magenta con una L gris
	           DW 0,16,5,5,2,0, 1,17,3,1,3,0, 1,17,1,3,3,0, 315,16,5,5,2,0
	           DW 316,17,3,1,3,0, 318,17,1,3,3,0, 0,195,5,5,2,0, 1,198,3,1,3,0
	           DW 1,196,1,3,3,0, 315,195,5,5,2,0, 316,198,3,1,3,0, 318,196,1,3,3,0
;   marcas magenta arriba
	           DW 52,16,10,3,2,0, 53,17,8,1,3,0, 155,16,10,3,2,0, 156,17,8,1,3,0
	           DW 258,16,10,3,2,0, 259,17,8,1,3,0
;   marcas magenta a los lados
	           DW 0,112,3,10,2,0, 1,113,1,8,3,0, 317,112,3,10,2,0, 318,113,1,8,3,0
	           DW 0,160,3,10,2,0, 1,161,1,8,3,0, 317,160,3,10,2,0, 318,161,1,8,3,0
;   pistas de las patitas de arriba hasta el marco (cian)
	           DW 104,19,1,14,1,0, 114,19,1,14,1,0, 124,19,1,14,1,0, 134,19,1,14,1,0
	           DW 144,19,1,14,1,0, 154,19,1,14,1,0, 164,19,1,14,1,0, 174,19,1,14,1,0
	           DW 184,19,1,14,1,0, 194,19,1,14,1,0, 204,19,1,14,1,0, 214,19,1,14,1,0
;   pistas punteadas de las patitas de abajo hasta los contactos
	           DW 104,85,1,6,1,1, 11,90,93,1,1,1, 114,85,1,12,1,1, 11,96,103,1,1,1
	           DW 124,85,1,18,1,1, 11,102,113,1,1,1, 134,85,1,24,1,1, 11,108,123,1,1,1
	           DW 144,85,1,30,1,1, 11,114,133,1,1,1, 154,85,1,36,1,1, 11,120,143,1,1,1
	           DW 164,85,1,36,1,1, 165,120,144,1,1,1, 174,85,1,30,1,1, 175,114,134,1,1,1
	           DW 184,85,1,24,1,1, 185,108,124,1,1,1, 194,85,1,18,1,1, 195,102,114,1,1,1
	           DW 204,85,1,12,1,1, 205,96,104,1,1,1, 214,85,1,6,1,1, 215,90,94,1,1,1
;   contactos redondos a los lados (anillos de 5 x 5)
	           DW 7,88,3,1,1,0, 7,92,3,1,1,0, 6,89,1,3,1,0, 10,89,1,3,1,0
	           DW 310,88,3,1,1,0, 310,92,3,1,1,0, 309,89,1,3,1,0, 313,89,1,3,1,0
	           DW 7,94,3,1,1,0, 7,98,3,1,1,0, 6,95,1,3,1,0, 10,95,1,3,1,0
	           DW 310,94,3,1,1,0, 310,98,3,1,1,0, 309,95,1,3,1,0, 313,95,1,3,1,0
	           DW 7,100,3,1,1,0, 7,104,3,1,1,0, 6,101,1,3,1,0, 10,101,1,3,1,0
	           DW 310,100,3,1,1,0, 310,104,3,1,1,0, 309,101,1,3,1,0, 313,101,1,3,1,0
	           DW 7,106,3,1,1,0, 7,110,3,1,1,0, 6,107,1,3,1,0, 10,107,1,3,1,0
	           DW 310,106,3,1,1,0, 310,110,3,1,1,0, 309,107,1,3,1,0, 313,107,1,3,1,0
	           DW 7,112,3,1,1,0, 7,116,3,1,1,0, 6,113,1,3,1,0, 10,113,1,3,1,0
	           DW 310,112,3,1,1,0, 310,116,3,1,1,0, 309,113,1,3,1,0, 313,113,1,3,1,0
	           DW 7,118,3,1,1,0, 7,122,3,1,1,0, 6,119,1,3,1,0, 10,119,1,3,1,0
	           DW 310,118,3,1,1,0, 310,122,3,1,1,0, 309,119,1,3,1,0, 313,119,1,3,1,0


;   ===== Paso 18: estrellas en los niveles y musica =====
	STAR_COUNT DW 32h                    ;50 estrellas
	STARS_X DW 32h DUP (0)               ;X de cada estrella
	STARS_Y DW 32h DUP (0)               ;Y de cada estrella
	STARS_COLOR DB 32h DUP (0)           ;color de cada estrella
	STARS_MIN_Y DW 06h                   ;las estrellas van de Y = STARS_MIN_Y ...
	STARS_RANGE_Y DW 0BAh                ;... hasta STARS_MIN_Y + STARS_RANGE_Y - 1
	RECT_RIGHT DW 0                      ;borde derecho del rectangulo donde se redibujan estrellas
	RECT_BOTTOM DW 0                     ;borde de abajo

	MUSIC_ON DB 01h                      ;1 = musica activada (la tecla M la apaga y la prende)
	MUSIC_PLAYING DB 0                   ;1 = hay una cancion sonando
	MUSIC_START DW 0                     ;donde empieza la cancion (para repetirla)
	MUSIC_POS DW 0                       ;nota que esta sonando
	MUSIC_NOTE_END DW 0                  ;tick del reloj en que termina esa nota
	SPEAKER_DIVISOR DW 0                 ;que tono tiene ahora el parlante (0 = apagado)
	TEXT_PAUSE_MUSIC DB 'M - MUSIC ON/OFF','$' ;opcion de la pausa: musica

;   Menu: misteriosa y electronica (~110 BPM: corcheas de 5 ticks)
	MUSIC_MENU DW NOTE_A3,5, NOTE_E4,5, NOTE_A4,5, NOTE_C5,5, NOTE_B4,5, NOTE_E4,5
	           DW NOTE_G4,5, NOTE_B4,5, NOTE_F4,5, NOTE_A4,5, NOTE_C5,5, NOTE_E5,5
	           DW NOTE_D5,5, NOTE_C5,5, NOTE_B4,5, NOTE_GS4,5, NOTE_A3,5, NOTE_E4,5
	           DW NOTE_A4,5, NOTE_C5,5, NOTE_E5,5, NOTE_D5,5, NOTE_C5,5, NOTE_B4,5
	           DW NOTE_F4,5, NOTE_A4,5, NOTE_D5,5, NOTE_F5,5, NOTE_E5,5, NOTE_C5,5
	           DW NOTE_B4,5, NOTE_GS4,10
	           DW 0FFFFh                   ;fin: vuelve a empezar
;   Nivel 1: alegre y sencilla (~115 BPM: corcheas de 5 y 4 ticks)
	MUSIC_LEVEL1 DW NOTE_C5,5, NOTE_E5,5, NOTE_G5,5, NOTE_E5,4, NOTE_F5,5, NOTE_D5,5
	             DW NOTE_B4,5, NOTE_D5,4, NOTE_C5,5, NOTE_E5,5, NOTE_G5,5, NOTE_C6,4
	             DW NOTE_G5,10, NOTE_A5,5, NOTE_G5,5, NOTE_F5,5, NOTE_E5,4, NOTE_D5,5
	             DW NOTE_E5,5, NOTE_F5,5, NOTE_D5,4, NOTE_E5,5, NOTE_C5,5, NOTE_D5,5
	             DW NOTE_B4,4, NOTE_C5,10
	             DW 0FFFFh                   ;fin: vuelve a empezar
;   Nivel 2: aventurera (~125 BPM: 5 y 4 ticks)
	MUSIC_LEVEL2 DW NOTE_D5,5, NOTE_A4,4, NOTE_D5,5, NOTE_E5,4, NOTE_FS5,5, NOTE_E5,4
	             DW NOTE_D5,5, NOTE_A4,4, NOTE_G4,5, NOTE_B4,4, NOTE_D5,5, NOTE_G5,4
	             DW NOTE_FS5,5, NOTE_E5,4, NOTE_D5,5, NOTE_CS5,4, NOTE_D5,5, NOTE_A4,4
	             DW NOTE_D5,5, NOTE_FS5,4, NOTE_A5,5, NOTE_G5,4, NOTE_FS5,5, NOTE_E5,4
	             DW NOTE_D5,5, NOTE_FS5,4, NOTE_E5,5, NOTE_CS5,4, NOTE_D5,9, NOTE_A4,9
	             DW 0FFFFh                   ;fin: vuelve a empezar
;   Nivel 3: tension electronica (~135 BPM: 4 ticks, con una nota grave que se repite)
	MUSIC_LEVEL3 DW NOTE_E4,4, NOTE_E5,4, NOTE_E4,4, NOTE_D5,4, NOTE_E4,4, NOTE_C5,4
	             DW NOTE_E4,4, NOTE_B4,4, NOTE_E4,4, NOTE_E5,4, NOTE_E4,4, NOTE_D5,4
	             DW NOTE_C5,4, NOTE_B4,4, NOTE_A4,4, NOTE_B4,4, NOTE_E4,4, NOTE_G5,4
	             DW NOTE_E4,4, NOTE_FS5,4, NOTE_E4,4, NOTE_E5,4, NOTE_E4,4, NOTE_D5,4
	             DW NOTE_C5,4, NOTE_B4,4, NOTE_A4,4, NOTE_G4,4, NOTE_FS4,4, NOTE_G4,4
	             DW NOTE_A4,4, NOTE_B4,4
	             DW 0FFFFh                   ;fin: vuelve a empezar
;   Nivel 4: intensa y rapida (~145 BPM: 4, 4 y 3 ticks)
	MUSIC_LEVEL4 DW NOTE_A4,4, NOTE_A5,4, NOTE_G5,3, NOTE_A5,4, NOTE_E5,4, NOTE_A5,3
	             DW NOTE_D5,4, NOTE_A5,4, NOTE_F5,3, NOTE_A5,4, NOTE_E5,4, NOTE_A5,3
	             DW NOTE_D5,4, NOTE_C5,4, NOTE_B4,3, NOTE_GS4,4, NOTE_A4,4, NOTE_C5,4
	             DW NOTE_E5,3, NOTE_A5,4, NOTE_G5,4, NOTE_E5,3, NOTE_F5,4, NOTE_D5,4
	             DW NOTE_E5,3, NOTE_C5,4, NOTE_D5,4, NOTE_B4,3, NOTE_C5,4, NOTE_A4,4
	             DW NOTE_B4,3, NOTE_GS4,4
	             DW 0FFFFh                   ;fin: vuelve a empezar
;   Nivel 5 (jefe): batalla final (~160 BPM: 3 y 4 ticks)
	MUSIC_BOSS DW NOTE_D4,3, NOTE_F4,4, NOTE_A4,3, NOTE_D5,4, NOTE_CS5,3, NOTE_A4,4
	           DW NOTE_F4,3, NOTE_E4,4, NOTE_D4,3, NOTE_F4,4, NOTE_A4,3, NOTE_D5,4
	           DW NOTE_E5,3, NOTE_F5,4, NOTE_E5,3, NOTE_CS5,4, NOTE_BB4,3, NOTE_D5,4
	           DW NOTE_F5,3, NOTE_BB4,4, NOTE_A4,3, NOTE_CS5,4, NOTE_E5,3, NOTE_A4,4
	           DW NOTE_D5,3, NOTE_A4,4, NOTE_F4,3, NOTE_D4,4, NOTE_CS5,7, NOTE_D5,7
	           DW 0FFFFh                   ;fin: vuelve a empezar
;   Victoria: triunfal (~130 BPM: 4 ticks)
	MUSIC_VICTORY DW NOTE_G4,4, NOTE_C5,4, NOTE_E5,4, NOTE_G5,8, NOTE_E5,4, NOTE_G5,12
	              DW NOTE_F5,4, NOTE_A5,4, NOTE_C6,8, NOTE_A5,4, NOTE_G5,12, NOTE_E5,4
	              DW NOTE_F5,4, NOTE_G5,4, NOTE_A5,4, NOTE_B5,4, NOTE_C6,16, NOTE_REST,8
	              DW 0FFFFh                   ;fin: vuelve a empezar

DATA ENDS                                ;fin del segmento de datos

CODE SEGMENT PARA 'CODE'                 ;segmento de codigo: las instrucciones del juego

	MAIN PROC FAR                        ;procedimiento principal: prepara todo y tiene el ciclo del juego
	ASSUME CS:CODE,DS:DATA,SS:STACK      ;decirle a MASM que segmento usa cada registro (CS, DS, SS)
	PUSH DS                              ;guardar DS en la pila
	SUB AX,AX                            ;poner AX en cero
	PUSH AX                              ;guardar AX en la pila
	MOV AX,DATA                          ;cargar en AX la direccion del segmento DATA
	MOV DS,AX                            ;copiar AX en DS (ahora DS apunta a nuestras variables)
	POP AX                               ;sacar el valor de arriba de la pila y ponerlo en AX
	POP AX                               ;sacar el valor de arriba de la pila y ponerlo en AX

		CALL CLEAR_SCREEN                ;configurar el modo de video inicial
		CALL INIT_MOUSE                  ;revisar si hay mouse

		CHECK_TIME:                      ;ciclo que revisa el tiempo

			CMP EXITING_GAME,01h         ;comparar salir del juego con 1
			JE START_EXIT_PROCESS        ;si son iguales: saltar a START_EXIT_PROCESS

			CMP CURRENT_SCENE,00h        ;comparar escena actual con 0
			JE SHOW_MAIN_MENU            ;si son iguales: saltar a SHOW_MAIN_MENU

			CMP GAME_ACTIVE,00h          ;comparar juego activo con 0
			JE SHOW_GAME_OVER            ;si son iguales: saltar a SHOW_GAME_OVER

			MOV AH,2Ch 					 ;pedir la hora del sistema
			INT 21h    					 ;CH = hora CL = minuto DH = segundo DL = centesimas de segundo

			CMP DL,TIME_AUX  			 ;la centesima actual es igual a la anterior (TIME_AUX)?
			JE CHECK_TIME    		     ;si es igual, volver a revisar

;           Si llega a este punto, es porque el tiempo avanzo

			MOV TIME_AUX,DL              ;guardar la nueva centesima
			CALL UPDATE_SOUND            ;apagar el sonido cuando se acabe su tiempo
			CALL UPDATE_MUSIC            ;musica de fondo (si no hay un efecto sonando)

;           1) Borrar la pelota y la paleta donde estaban (pintarlas de negro)
			CALL DRAW_CAPSULE            ;borrar la capsula (en modo XOR, dibujarla otra vez la borra)
			MOV BL,00h                   ;color 0 = negro (el color del fondo)
			CALL DRAW_BALL               ;dibujar o borrar la pelota
			CALL DRAW_PADDLE             ;dibujar o borrar la paleta

;           2) Mover todo y revisar los choques
			CMP BALL_ON_PADDLE,01h       ;la pelota esta esperando en la paleta?
			JE BALL_IS_WAITING           ;si: no se mueve sola ni puede romper bloques
			CALL MOVE_BALL               ;mover la pelota (paredes, techo y paleta)
			CALL CHECK_BRICKS            ;revisar si la pelota toca un bloque
			BALL_IS_WAITING:
			CALL MOVE_PADDLE             ;mover la paleta (revisar si se presiono A o D)
			CALL MOVE_PADDLE_WITH_MOUSE  ;mover la paleta con el mouse (y clic = lanzar)
			CALL UPDATE_BULLETS          ;las balas suben (poder del nivel 5)
			CALL UPDATE_BOSS             ;el jefe final (solo en el nivel 5)
			CALL MOVE_CAPSULE            ;la capsula baja (y se revisa si la paleta la atrapa)
			CALL STICK_BALL_TO_PADDLE    ;si la pelota espera, se mueve junto con la paleta

;           3) Dibujar la pelota y la paleta en su nueva posicion
			CALL DRAW_CAPSULE            ;dibujar la capsula en su nueva posicion
			MOV BL,02h                   ;dibujar (la pelota usa sus propios colores)
			CALL DRAW_BALL               ;dibujar o borrar la pelota
			MOV BL,03h                   ;color 3 = gris claro
			CALL DRAW_PADDLE             ;dibujar o borrar la paleta

			CALL DRAW_UI                 ;dibujar la interfaz del juego (los puntajes)

			JMP CHECK_TIME               ;despues de todo, volver a revisar el tiempo

			SHOW_GAME_OVER:
				CALL DRAW_GAME_OVER_MENU ;pantalla de game over
				JMP CHECK_TIME           ;saltar a CHECK_TIME

			SHOW_MAIN_MENU:
				CALL DRAW_MAIN_MENU      ;pantalla del menu
				JMP CHECK_TIME           ;saltar a CHECK_TIME

			START_EXIT_PROCESS:
				CALL CONCLUDE_EXIT_GAME  ;salir del juego

		RET                              ;volver a quien lo llamo
	MAIN ENDP

	MOVE_BALL PROC NEAR                  ;mover la pelota y revisar sus choques

;       Guardar donde esta la pelota antes de moverla (si choca con un bloque, CHECK_BRICKS la regresa aqui)
		MOV AX,BALL_X                    ;AX = X de la pelota
		MOV BALL_PREV_X,AX               ;X anterior de la pelota = AX
		MOV AX,BALL_Y                    ;AX = Y de la pelota
		MOV BALL_PREV_Y,AX               ;Y anterior de la pelota = AX

;       Movimiento horizontal 
		MOV AX,BALL_VELOCITY_X           ;AX = velocidad X de la pelota
		ADD BALL_X,AX                    ;BALL_X = BALL_X + velocidad X

;       Pared izquierda: BALL_X < WINDOW_BOUNDS ?
		MOV AX,WINDOW_BOUNDS             ;AX = margen de los bordes
		CMP BALL_X,AX                    ;comparar X de la pelota con AX
		JL BOUNCE_LEFT_WALL              ;si: rebotar

;       Pared derecha: BALL_X > WINDOW_WIDTH - BALL_SIZE - WINDOW_BOUNDS ?
		MOV AX,WINDOW_WIDTH              ;AX = ancho de la pantalla
		SUB AX,BALL_SIZE                 ;AX = AX - tamano de la pelota
		SUB AX,WINDOW_BOUNDS             ;AX = AX - margen de los bordes
		CMP BALL_X,AX                    ;comparar X de la pelota con AX
		JG BOUNCE_RIGHT_WALL             ;si: rebotar
		JMP MOVE_BALL_VERTICALLY         ;no toco ninguna pared

		BOUNCE_LEFT_WALL:
			MOV BALL_X,AX                ;dejarla justo en el borde (AX = WINDOW_BOUNDS)
			NEG BALL_VELOCITY_X          ;rebotar: ahora va hacia la derecha
			CALL SOUND_WALL              ;sonido de pared
			JMP MOVE_BALL_VERTICALLY     ;saltar a MOVE_BALL_VERTICALLY

		BOUNCE_RIGHT_WALL:
			MOV BALL_X,AX                ;dejarla justo en el borde
			NEG BALL_VELOCITY_X          ;rebotar: ahora va hacia la izquierda
			CALL SOUND_WALL              ;sonido de pared

;       Movimiento vertical 
		MOVE_BALL_VERTICALLY:
			MOV AX,BALL_VELOCITY_Y       ;AX = velocidad Y de la pelota
			ADD BALL_Y,AX                ;BALL_Y = BALL_Y + velocidad Y

;       Techo: BALL_Y < CEILING_Y ? (el techo esta debajo de la linea del puntaje)
		MOV AX,CEILING_Y                 ;AX = Y del techo
		CMP BALL_Y,AX                    ;comparar Y de la pelota con AX
		JL BOUNCE_CEILING                ;si: rebotar

;       Piso: BALL_Y > WINDOW_HEIGHT - BALL_SIZE - WINDOW_BOUNDS ?
		MOV AX,WINDOW_HEIGHT             ;AX = alto de la pantalla
		SUB AX,BALL_SIZE                 ;AX = AX - tamano de la pelota
		SUB AX,WINDOW_BOUNDS             ;AX = AX - margen de los bordes
		CMP BALL_Y,AX                    ;comparar Y de la pelota con AX
		JG BALL_FELL                     ;si: la paleta no la atrapo

;       Choque con la paleta: dos rectangulos se tocan si
;       BALL_X + BALL_SIZE > PADDLE_X  y  BALL_X < PADDLE_X + PADDLE_WIDTH
;       BALL_Y + BALL_SIZE > PADDLE_Y  y  BALL_Y < PADDLE_Y + PADDLE_HEIGHT
		MOV AX,BALL_X                    ;AX = X de la pelota
		ADD AX,BALL_SIZE                 ;AX = AX + tamano de la pelota
		CMP AX,PADDLE_X                  ;comparar AX con X de la paleta
		JNG EXIT_BALL_MOVEMENT           ;la pelota esta a la izquierda de la paleta

		MOV AX,PADDLE_X                  ;AX = X de la paleta
		ADD AX,PADDLE_WIDTH              ;AX = AX + ancho de la paleta
		CMP BALL_X,AX                    ;comparar X de la pelota con AX
		JNL EXIT_BALL_MOVEMENT           ;la pelota esta a la derecha de la paleta

		MOV AX,BALL_Y                    ;AX = Y de la pelota
		ADD AX,BALL_SIZE                 ;AX = AX + tamano de la pelota
		CMP AX,PADDLE_Y                  ;comparar AX con Y de la paleta
		JNG EXIT_BALL_MOVEMENT           ;la pelota esta arriba de la paleta

		MOV AX,PADDLE_Y                  ;AX = Y de la paleta
		ADD AX,PADDLE_HEIGHT             ;AX = AX + alto de la paleta
		CMP BALL_Y,AX                    ;comparar Y de la pelota con AX
		JNL EXIT_BALL_MOVEMENT           ;la pelota esta abajo de la paleta

;       Si llega aqui, la pelota toca la paleta
		CMP BALL_VELOCITY_Y,00h          ;comparar velocidad Y de la pelota con 0
		JL EXIT_BALL_MOVEMENT            ;si ya va subiendo, no hacer nada
		MOV AX,PADDLE_Y                  ;ponerla justo encima de la paleta para que no se meta en ella:
		SUB AX,BALL_SIZE                 ;BALL_Y = PADDLE_Y - BALL_SIZE - 1
		DEC AX                           ;(-1 porque la pelota se pinta de BALL_SIZE + 1 pixeles)
		MOV BALL_Y,AX                    ;Y de la pelota = AX
		NEG BALL_VELOCITY_Y              ;rebotar: ahora va hacia arriba
		CALL PADDLE_BOUNCE_ANGLE         ;la direccion X depende de donde pego en la paleta
		CALL SOUND_PADDLE                ;sonido de paleta
		RET                              ;volver a quien lo llamo

		BOUNCE_CEILING:
			MOV BALL_Y,AX                ;dejarla justo en el borde (AX = CEILING_Y)
			NEG BALL_VELOCITY_Y          ;rebotar: ahora va hacia abajo
			CALL SOUND_WALL              ;sonido de techo
			RET                          ;volver a quien lo llamo

		BALL_FELL:
			CALL LOSE_LIFE               ;perder una vida (o se acaba el juego)
			RET                          ;volver a quien lo llamo

		EXIT_BALL_MOVEMENT:
			RET                          ;volver a quien lo llamo
	MOVE_BALL ENDP

	MOVE_PADDLE PROC NEAR                ;teclas del juego: A / D mueven la paleta, ESPACIO lanza o dispara, P o ESC = pausa

;       Revisar si hay una tecla presionada
		MOV AH,01h                       ;AH = 01h: hay una tecla? (ZF = 1 si no hay)
		INT 16h                          ; BIOS del teclado: hay alguna tecla en espera?
		JNZ PADDLE_KEY_WAITING           ;ZF = 0: hay una tecla
		RET                              ;ZF = 1: no hay tecla, salir

		PADDLE_KEY_WAITING:

;       Leer la tecla (AL = caracter ASCII)
		MOV AH,00h                       ;AH = 00h: sacar la tecla (AH = codigo, AL = letra)
		INT 16h                          ; ahora si, sacar la tecla -> AL = su letra (ASCII)

;       'a' o 'A' -> mover a la izquierda
		CMP AL,'a'                       ;comparar AL con 'a'
		JE MOVE_PADDLE_LEFT              ;si son iguales: saltar a MOVE_PADDLE_LEFT
		CMP AL,'A'                       ;comparar AL con 'A'
		JE MOVE_PADDLE_LEFT              ;si son iguales: saltar a MOVE_PADDLE_LEFT

;       'd' o 'D' -> mover a la derecha
		CMP AL,'d'                       ;comparar AL con 'd'
		JE MOVE_PADDLE_RIGHT             ;si son iguales: saltar a MOVE_PADDLE_RIGHT
		CMP AL,'D'                       ;comparar AL con 'D'
		JE MOVE_PADDLE_RIGHT             ;si son iguales: saltar a MOVE_PADDLE_RIGHT

;       ESPACIO -> lanzar la pelota (o disparar)
		CMP AL,' '                       ;comparar AL con ESPACIO
		JE LAUNCH_BALL                   ;si son iguales: saltar a LAUNCH_BALL

;       M -> musica si / no
		CMP AL,'m'                       ;comparar AL con 'm'
		JE MUSIC_KEY                     ;si son iguales: saltar a MUSIC_KEY
		CMP AL,'M'                       ;comparar AL con 'M'
		JE MUSIC_KEY                     ;si son iguales: saltar a MUSIC_KEY

;       P o ESC -> pausa
		CMP AL,'p'                       ;comparar AL con 'p'
		JE PAUSE_KEY                     ;si son iguales: saltar a PAUSE_KEY
		CMP AL,'P'                       ;comparar AL con 'P'
		JE PAUSE_KEY                     ;si son iguales: saltar a PAUSE_KEY
		CMP AL,1Bh                       ;1Bh = codigo de la tecla ESC
		JE PAUSE_KEY                     ;si son iguales: saltar a PAUSE_KEY
		JMP EXIT_PADDLE_MOVEMENT         ;otra tecla: no hacer nada
;       Mover la paleta a la izquierda
		MOVE_PADDLE_LEFT:
			MOV AX,PADDLE_VELOCITY       ;AX = velocidad de la paleta
			SUB PADDLE_X,AX              ;PADDLE_X = PADDLE_X - velocidad

			MOV AX,WINDOW_BOUNDS         ;AX = margen de los bordes
			CMP PADDLE_X,AX              ;se paso del borde izquierdo?
			JL FIX_PADDLE_LEFT_POSITION  ;si es menor: saltar a FIX_PADDLE_LEFT_POSITION
			JMP EXIT_PADDLE_MOVEMENT     ;saltar a EXIT_PADDLE_MOVEMENT

			FIX_PADDLE_LEFT_POSITION:
				MOV PADDLE_X,AX          ;dejarla justo en el borde
				JMP EXIT_PADDLE_MOVEMENT ;saltar a EXIT_PADDLE_MOVEMENT
;        Mover la paleta a la derecha
		MOVE_PADDLE_RIGHT:
			MOV AX,PADDLE_VELOCITY       ;AX = velocidad de la paleta
			ADD PADDLE_X,AX              ;PADDLE_X = PADDLE_X + velocidad

			MOV AX,WINDOW_WIDTH          ;limite = WINDOW_WIDTH - WINDOW_BOUNDS - PADDLE_WIDTH
			SUB AX,WINDOW_BOUNDS         ;AX = AX - margen de los bordes
			SUB AX,PADDLE_WIDTH          ;AX = AX - ancho de la paleta
			CMP PADDLE_X,AX              ;se paso del borde derecho?
			JG FIX_PADDLE_RIGHT_POSITION ;si es mayor: saltar a FIX_PADDLE_RIGHT_POSITION
			JMP EXIT_PADDLE_MOVEMENT     ;saltar a EXIT_PADDLE_MOVEMENT

			FIX_PADDLE_RIGHT_POSITION:
				MOV PADDLE_X,AX          ;dejarla justo en el borde
				JMP EXIT_PADDLE_MOVEMENT ;saltar a EXIT_PADDLE_MOVEMENT

		LAUNCH_BALL:
			CALL LAUNCH_OR_SHOOT         ;lanzar la pelota (o disparar si tiene el poder de las balas)
			JMP EXIT_PADDLE_MOVEMENT     ;saltar a EXIT_PADDLE_MOVEMENT

		MUSIC_KEY:
			CALL TOGGLE_MUSIC            ;prender o apagar la musica
			JMP EXIT_PADDLE_MOVEMENT     ;saltar a EXIT_PADDLE_MOVEMENT

		PAUSE_KEY:
			CALL PAUSE_GAME              ;pausa (o volver al menu)
			JMP EXIT_PADDLE_MOVEMENT     ;saltar a EXIT_PADDLE_MOVEMENT

		EXIT_PADDLE_MOVEMENT:
			RET                          ;volver a quien lo llamo
	MOVE_PADDLE ENDP

	INIT_MOUSE PROC NEAR                 ;revisar si hay mouse y prepararlo (INT 33h = driver del mouse)

		MOV AX,0000h                     ;funcion 0: reiniciar el mouse (y dejar la flechita escondida)
		INT 33h                          ;AX = FFFFh si hay mouse, 0000h si no hay
		CMP AX,0FFFFh                    ;hay mouse?
		JNE NO_MOUSE_FOUND               ;no: se juega solo con el teclado
		MOV MOUSE_PRESENT,01h            ;si: anotarlo

;       En los modos de 320 pixeles el driver cuenta X de 0 a 639 (el doble): se divide entre 2 al leerlo
		MOV AX,0007h                     ;funcion 7: limites horizontales del mouse
		MOV CX,0000h                     ;minimo 0
		MOV DX,027Fh                     ;maximo 639
		INT 33h                          ;mouse: rango de X (de CX a DX)

		NO_MOUSE_FOUND:
			RET                          ;volver a quien lo llamo
	INIT_MOUSE ENDP

	MOVE_PADDLE_WITH_MOUSE PROC NEAR     ;la paleta sigue al mouse (si se movio) y el clic izquierdo lanza la pelota

		CMP MOUSE_PRESENT,01h            ;hay mouse?
		JNE MOUSE_PADDLE_DONE            ;no: nada que hacer

		MOV AX,0003h                     ;funcion 3: leer el mouse
		INT 33h                          ;CX = X (0 a 639), DX = Y, BX = botones (bit 0 = izquierdo, bit 1 = derecho)

;       Clic izquierdo = lanzar la pelota o disparar (igual que ESPACIO)
		TEST BX,0001h                    ;el bit 0 esta en 1? (TEST hace un AND sin guardar el resultado)
		JZ MOUSE_NOT_CLICKED             ;no: no hay clic
		PUSH CX                          ;guardar la X del mouse
		CALL LAUNCH_OR_SHOOT             ;si: lanzar la pelota (o disparar)
		POP CX                           ;recuperar CX de la pila
		MOUSE_NOT_CLICKED:

;       Solo mover la paleta si el mouse se movio (asi A y D siguen funcionando)
		CMP CX,MOUSE_LAST_X              ;la X es igual a la de antes?
		JE MOUSE_PADDLE_DONE             ;si: el mouse no se movio
		MOV MOUSE_LAST_X,CX              ;guardar la X nueva

;       Centrar la paleta en el mouse: PADDLE_X = X / 2 - PADDLE_WIDTH / 2
;       Ejemplo: mouse en 320 -> 320 / 2 = 160 (mitad de la pantalla) -> 160 - 20 = 140
		SHR CX,1                         ;X de 0 a 639 -> 0 a 319 (pixeles de la pantalla)
		MOV AX,PADDLE_WIDTH              ;AX = ancho de la paleta
		SHR AX,1                         ;AX = mitad de la paleta
		SUB CX,AX                        ;CX = donde empieza la paleta (puede salir negativo)

;       Que no se salga por la izquierda
		CMP CX,WINDOW_BOUNDS             ;comparar CX con margen de los bordes
		JGE MOUSE_LEFT_OK                ;si es mayor o igual: saltar a MOUSE_LEFT_OK
		MOV CX,WINDOW_BOUNDS             ;dejarla en el borde
		MOUSE_LEFT_OK:

;       Que no se salga por la derecha (limite = WINDOW_WIDTH - WINDOW_BOUNDS - PADDLE_WIDTH)
		MOV AX,WINDOW_WIDTH              ;AX = ancho de la pantalla
		SUB AX,WINDOW_BOUNDS             ;AX = AX - margen de los bordes
		SUB AX,PADDLE_WIDTH              ;AX = AX - ancho de la paleta
		CMP CX,AX                        ;comparar CX con AX
		JLE MOUSE_RIGHT_OK               ;si es menor o igual: saltar a MOUSE_RIGHT_OK
		MOV CX,AX                        ;dejarla en el borde
		MOUSE_RIGHT_OK:

		MOV PADDLE_X,CX                  ;la paleta va a donde esta el mouse

		MOUSE_PADDLE_DONE:
			RET                          ;volver a quien lo llamo
	MOVE_PADDLE_WITH_MOUSE ENDP
	
	RESET_BALL_POSITION PROC NEAR        ;la pelota vuelve a la paleta y espera ahi hasta que se presione ESPACIO

		MOV BALL_ON_PADDLE,01h           ;la pelota espera encima de la paleta
		CALL STICK_BALL_TO_PADDLE        ;ponerla ahi de una vez

		NEG BALL_VELOCITY_X              ;cambiar de lado cada vez (una vez a la derecha, otra a la izquierda)

		CMP BALL_VELOCITY_Y,00h          ;ya va hacia arriba (velocidad negativa)?
		JL BALL_ALREADY_GOING_UP         ;si: dejarla asi
		NEG BALL_VELOCITY_Y              ;no: darle la vuelta para que suba
		BALL_ALREADY_GOING_UP:

		RET                              ;volver a quien lo llamo
	RESET_BALL_POSITION ENDP

	STICK_BALL_TO_PADDLE PROC NEAR       ;si la pelota esta esperando, ponerla encima del centro de la paleta

		CMP BALL_ON_PADDLE,01h           ;la pelota esta esperando en la paleta?
		JNE STICK_BALL_DONE              ;no: ya esta en juego, no tocarla

;       X: centro de la paleta menos la mitad de la pelota
;       Ejemplo: PADDLE_X = 140, ancho 40 -> centro 160 -> BALL_X = 160 - 2 = 158
		MOV AX,PADDLE_WIDTH              ;AX = ancho de la paleta
		SHR AX,1                         ;AX = mitad del ancho de la paleta (SHR 1 = dividir entre 2)
		ADD AX,PADDLE_X                  ;AX = centro de la paleta
		MOV BX,BALL_SIZE                 ;BX = tamano de la pelota
		SHR BX,1                         ;BX = mitad de la pelota
		SUB AX,BX                        ;AX = AX - BX
		MOV BALL_X,AX                    ;X de la pelota = AX

;       Y: justo encima de la paleta (180 - 4 - 1 = 175)
		MOV AX,PADDLE_Y                  ;AX = Y de la paleta
		SUB AX,BALL_SIZE                 ;AX = AX - tamano de la pelota
		DEC AX                           ;AX - 1
		MOV BALL_Y,AX                    ;Y de la pelota = AX

		STICK_BALL_DONE:
			RET                          ;volver a quien lo llamo
	STICK_BALL_TO_PADDLE ENDP

	PADDLE_BOUNCE_ANGLE PROC NEAR        ;la velocidad X depende de en que parte de la paleta pego la pelota

;       Distancia entre el centro de la pelota y el centro de la paleta, dividida entre 4:
;       Ejemplo: paleta en X=140 de 40 de ancho -> centro 160
;       pelota con centro en 152 -> 152 - 160 = -8  ->  -8 / 4 = -2 -> sale hacia la izquierda
;       pelota con centro en 176 -> 176 - 160 = 16  ->  16 / 4 =  4 -> sale muy inclinada a la derecha
		MOV AX,BALL_SIZE                 ;AX = tamano de la pelota
		SHR AX,1                         ;mitad de la pelota
		ADD AX,BALL_X                    ;AX = centro de la pelota
		MOV BX,PADDLE_WIDTH              ;BX = ancho de la paleta
		SHR BX,1                         ;mitad de la paleta
		ADD BX,PADDLE_X                  ;BX = centro de la paleta
		SUB AX,BX                        ;AX = distancia (negativa = a la izquierda del centro)
		SAR AX,1                         ;SAR divide entre 2 sin perder el signo (-10 -> -5)
		SAR AX,1                         ;otra vez: entre 4 en total (-5 -> -3, redondea hacia abajo)

;       Maximo 4 hacia cada lado
		CMP AX,04h                       ;comparar AX con 4
		JLE ANGLE_NOT_TOO_RIGHT          ;si es menor o igual: saltar a ANGLE_NOT_TOO_RIGHT
		MOV AX,04h                       ;AX = 4
		ANGLE_NOT_TOO_RIGHT:
		CMP AX,-4                        ;comparar AX con -4
		JGE ANGLE_NOT_TOO_LEFT           ;si es mayor o igual: saltar a ANGLE_NOT_TOO_LEFT
		MOV AX,-4                        ;AX = -4
		ANGLE_NOT_TOO_LEFT:

;       Si pego justo en el centro (0), que no suba recto: 1 hacia el lado al que iba
		CMP AX,00h                       ;comparar AX con 0
		JNE SET_BALL_ANGLE               ;si no son iguales: saltar a SET_BALL_ANGLE
		MOV AX,01h                       ;AX = 1
		CMP BALL_VELOCITY_X,00h          ;iba hacia la derecha?
		JG SET_BALL_ANGLE                ;si: +1
		MOV AX,-1                        ;no: -1

		SET_BALL_ANGLE:
			MOV BALL_VELOCITY_X,AX       ;velocidad X de la pelota = AX
			RET                          ;volver a quien lo llamo
	PADDLE_BOUNCE_ANGLE ENDP

	DRAW_BALL PROC NEAR                  ;dibujar la pelota (color en BL; 0 = borrar): redonda, o con espinas si BALL_SPIKY = 1
		CMP BL,00h                       ;se esta borrando la pelota?
		JE ERASE_BALL                    ;si: se borra el cuadrado completo

;       Un dibujo de 5 x 5 pixeles (cuadritos de 1 x 1)
		MOV AX,BALL_X                    ;AX = X de la pelota
		MOV BITMAP_X,AX                  ;X del dibujo = AX
		MOV AX,BALL_Y                    ;AX = Y de la pelota
		MOV BITMAP_Y,AX                  ;Y del dibujo = AX
		MOV BITMAP_WIDTH,05h             ;ancho del dibujo = 5
		MOV BITMAP_HEIGHT,05h            ;alto del dibujo = 5
		MOV SQUARE_WIDTH,01h             ;ancho del cuadrito = 1
		MOV SQUARE_HEIGHT,01h            ;alto del cuadrito = 1
		LEA SI,BALL_PICTURE              ;pelota redonda
		CMP BALL_SPIKY,01h               ;tiene espinas?
		JNE DRAW_BALL_PICTURE            ;si no son iguales: saltar a DRAW_BALL_PICTURE
		LEA SI,SPIKY_BALL                ;si: pelota con espinas
		DRAW_BALL_PICTURE:
		CALL DRAW_BITMAP                 ;dibujar el dibujo
		RET                              ;volver a quien lo llamo

;       Borrar: un cuadrado negro de BALL_SIZE + 1 = 5 pixeles
		ERASE_BALL:
		MOV AX,BALL_X                    ;AX = X de la pelota
		MOV SQUARE_X,AX                  ;X del cuadrito = AX
		MOV AX,BALL_Y                    ;AX = Y de la pelota
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV AX,BALL_SIZE                 ;AX = tamano de la pelota
		INC AX                           ;AX + 1
		MOV SQUARE_WIDTH,AX              ;ancho del cuadrito = AX
		MOV SQUARE_HEIGHT,AX             ;alto del cuadrito = AX
		CALL DRAW_SQUARE                 ;BL = 0 (negro)
		CALL REDRAW_BACKGROUND      ;volver a pintar las estrellas que borro
		RET                              ;volver a quien lo llamo
	DRAW_BALL ENDP

	DRAW_PADDLE PROC NEAR                ;dibujar la paleta pixel por pixel

		MOV CX,PADDLE_X                  ;columna inicial (X) de la paleta
		MOV DX,PADDLE_Y                  ;fila inicial (Y) de la paleta

		DRAW_PADDLE_HORIZONTAL:
			MOV AH,0Ch                   ;pintar un pixel
			MOV AL,BL                    ;el color viene en BL (0 = borrar, 3 = gris claro)
			MOV BH,00h                   ;pagina 0
			INT 10h                      ;pinta el pixel en la columna CX, fila DX

			INC CX                       ;siguiente columna (CX = CX + 1)
			MOV AX,CX                    ;ya pinte todo el ancho? (CX - PADDLE_X > PADDLE_WIDTH)
			SUB AX,PADDLE_X              ; AX = cuantas columnas avance desde el inicio
			CMP AX,PADDLE_WIDTH          ; ya avance mas que el ancho?
			JNG DRAW_PADDLE_HORIZONTAL   ;no: seguir en esta fila

			MOV CX,PADDLE_X              ;volver a la primera columna
			INC DX                       ;la siguiente fila (DX = DX + 1)

			MOV AX,DX                    ;copiar DX en AX, ya pinte todo el alto? (DX - PADDLE_Y > PADDLE_HEIGHT)
			SUB AX,PADDLE_Y              ;AX = cuantas filas baje desde el inicio
			CMP AX,PADDLE_HEIGHT         ; ya baje mas que el alto?
			JNG DRAW_PADDLE_HORIZONTAL   ;no: seguir con la siguiente fila


;       Con el poder de las balas, las puntas de la paleta son caniones magenta
		CMP BL,00h                       ;se esta borrando?
		JE DRAW_PADDLE_DONE              ;si: listo
		CMP HAS_GUN,01h                  ;tiene balas?
		JNE DRAW_PADDLE_DONE             ;no: listo
		MOV AX,PADDLE_X                  ;AX = X de la paleta
		MOV SQUARE_X,AX                  ;X del cuadrito = AX
		MOV AX,PADDLE_Y                  ;AX = Y de la paleta
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV SQUARE_WIDTH,04h             ;4 x 5 pixeles
		MOV SQUARE_HEIGHT,05h            ;alto del cuadrito = 5
		MOV BL,02h                       ;magenta
		CALL DRAW_SQUARE                 ;canion izquierdo
		MOV AX,PADDLE_X                  ;AX = X de la paleta
		ADD AX,PADDLE_WIDTH              ;AX = AX + ancho de la paleta
		SUB AX,03h                       ;AX = AX - 3
		MOV SQUARE_X,AX                  ;X del cuadrito = AX
		CALL DRAW_SQUARE                 ;canion derecho

		DRAW_PADDLE_DONE:
		RET                              ;volver a quien lo llamo
	DRAW_PADDLE ENDP


	LOAD_LEVEL PROC NEAR                 ;copiar el nivel CURRENT_LEVEL de LEVELS a BRICKS y contar los bloques que hay que romper

;       El nivel N empieza en LEVELS + (N - 1) * 88. Ejemplo: nivel 3 -> 2 * 88 = 176
		MOV AL,CURRENT_LEVEL             ;AL = nivel actual
		DEC AL                           ;el nivel 1 esta en la posicion 0 de LEVELS
		MOV BL,58h                       ;88 bytes por nivel
		MUL BL                           ;AX = AL * BL = (CURRENT_LEVEL - 1) * 88
		MOV SI,AX                        ;SI = donde empieza el nivel dentro de LEVELS
		MOV DI,0                         ;DI = numero de bloque dentro de BRICKS (0 a 87)
		MOV BRICKS_LEFT,00h              ;se van a contar los bloques normales

		LOAD_NEXT_BRICK:
			MOV AL,LEVELS[SI]            ;leer el bloque del nivel (0, 1 o 2)
			MOV BRICKS[DI],AL            ;copiarlo en BRICKS
			CMP AL,01h                   ;es un bloque normal?
			JE COUNT_THIS_BRICK          ;si: hay que romperlo
			CMP AL,03h                   ;es un ladrillo?
			JNE NOT_A_NORMAL_BRICK       ;no (vacio o irrompible): no se cuenta
			COUNT_THIS_BRICK:
			INC BRICKS_LEFT              ;si: uno mas para romper
			NOT_A_NORMAL_BRICK:
			INC SI                       ;SI + 1
			INC DI                       ;DI + 1
			CMP DI,BRICK_COUNT           ;ya copie los 88?
			JL LOAD_NEXT_BRICK           ;no: seguir

		RET                              ;volver a quien lo llamo
	LOAD_LEVEL ENDP

	START_NEW_GAME PROC NEAR             ;preparar una partida nueva: puntaje, vidas y nivel 1

		MOV SCORE,0                      ;puntaje en cero
		MOV LIVES,03h                    ;3 vidas
		MOV GAME_WON,00h                 ;todavia no gana
		MOV CURRENT_LEVEL,01h            ;empezar en el nivel 1
		CALL UPDATE_SCORE_TEXT           ;texto 'SCORE: 0000'
		CALL START_LEVEL                 ;pantalla limpia, bloques del nivel, paleta y pelota
		RET                              ;volver a quien lo llamo
	START_NEW_GAME ENDP

	START_LEVEL PROC NEAR                ;empezar el nivel CURRENT_LEVEL

		CALL CLEAR_SCREEN                ;borrar la pantalla (una sola vez al empezar el nivel)
		CALL DRAW_HUD_LINE               ;linea blanca debajo del puntaje
		CALL DRAW_GAME_STARS              ;estrellitas de fondo (antes de los bloques)
		CALL LOAD_LEVEL                  ;copiar el dibujo del nivel en BRICKS
		CMP CURRENT_LEVEL,05h            ;en el nivel del jefe los bloques llevan sombra magenta
		JNE START_LEVEL_PLAIN_BRICKS     ;si no son iguales: saltar a START_LEVEL_PLAIN_BRICKS
		MOV BRICK_STYLE,01h              ;estilo de bloque = 1
		START_LEVEL_PLAIN_BRICKS:
		CALL DRAW_BRICKS                 ;dibujar los bloques
		MOV BRICK_STYLE,00h              ;estilo de bloque = 0
		CALL UPDATE_LEVEL_TEXT           ;texto 'LEVEL: 1'
		CALL DRAW_LIVES_HEARTS           ;las vidas como corazones
		MOV CAPSULE_ACTIVE,00h           ;sin capsula cayendo
		MOV LIFE_CAPSULE_DROPPED,00h     ;la capsula de vida extra todavia no cae
		MOV SWORD_DROPPED,00h            ;la espada todavia no cae
		MOV SWORD_COUNTDOWN,04h          ;cae al romper el 4to bloque
		MOV BALL_SPIKY,00h               ;pelota sin espinas
		MOV HAS_GUN,00h                  ;sin balas
		MOV BULLET_ACTIVE,00h            ;bala volando = 0
		MOV [BULLET_ACTIVE+2],00h        ;bala volando (+2) = 0
		MOV BOSS_ALIVE,00h               ;jefe vivo = 0
		MOV BOSS_FLASH_TIMER,00h         ;tiempo del parpadeo = 0
		MOV BOARD_ON,00h                 ;sin circuito de fondo
		MOV CEILING_Y,12h                ;techo en Y = 18
		MOV DI,0                         ;DI = 0
		RESET_NEXT_BOLT:                 ;sin rayos
			MOV BOLT_ACTIVE[DI],00h      ;rayo cayendo (numero DI) = 0
			ADD DI,02h                   ;DI = DI + 2
			CMP DI,06h                   ;comparar DI con 6
			JL RESET_NEXT_BOLT           ;si es menor: saltar a RESET_NEXT_BOLT
		CMP CURRENT_LEVEL,05h            ;es el nivel del jefe?
		JNE START_LEVEL_NO_BOSS          ;si no son iguales: saltar a START_LEVEL_NO_BOSS
		CALL START_BOSS                  ;si: dibujar el chip y su barra de vida
		START_LEVEL_NO_BOSS:
		MOV PADDLE_X,8Ch                 ;paleta al centro
		CALL RESET_BALL_POSITION         ;la pelota espera encima de la paleta
		CALL START_LEVEL_MUSIC            ;la cancion de este nivel
		RET                              ;volver a quien lo llamo
	START_LEVEL ENDP

	LEVEL_COMPLETE PROC NEAR             ;se rompieron todos los bloques normales del nivel

		CMP CURRENT_LEVEL,05h            ;en el nivel del jefe se gana venciendo al jefe, no rompiendo bloques
		JE LEVEL_COMPLETE_DONE           ;si son iguales: saltar a LEVEL_COMPLETE_DONE
		INC CURRENT_LEVEL                ;pasar al siguiente nivel
		CALL SHOW_LEVEL_JOKE             ;pantalla con un chiste (o la presentacion del jefe)
		CALL START_LEVEL                 ;empezar el nivel
		LEVEL_COMPLETE_DONE:
			RET                          ;volver a quien lo llamo
	LEVEL_COMPLETE ENDP

	DRAW_ONE_BRICK PROC NEAR             ;dibujar un bloque en (BRICK_X, BRICK_Y) con el color de BL

		MOV CX,BRICK_X                   ;columna inicial (X)
		MOV DX,BRICK_Y                   ;fila inicial (Y)

		DRAW_BRICK_HORIZONTAL:
			MOV AH,0Ch                   ;pintar un pixel
			MOV AL,BL                    ;el color viene en BL (1 = cian, 0 = borrar)
			MOV BH,00h                   ;pagina 0
			INT 10h                      ;BIOS video: pintar el pixel (CX, DX) con el color AL

			INC CX                       ;siguiente columna
			MOV AX,CX                    ;ya pinte todo el ancho?
			SUB AX,BRICK_X               ;AX = AX - X del bloque
			CMP AX,BRICK_WIDTH           ;comparar AX con ancho del bloque
			JNG DRAW_BRICK_HORIZONTAL    ;no: seguir en esta fila

			MOV CX,BRICK_X               ;volver a la primera columna
			INC DX                       ;bajar una fila
			MOV AX,DX                    ;ya pinte todo el alto?
			SUB AX,BRICK_Y               ;AX = AX - Y del bloque
			CMP AX,BRICK_HEIGHT          ;comparar AX con alto del bloque
			JNG DRAW_BRICK_HORIZONTAL    ;no: seguir con la siguiente fila
		RET                              ;volver a quien lo llamo
	DRAW_ONE_BRICK ENDP

	DRAW_BRICKS PROC NEAR                ;dibujar todos los bloques del nivel (normales de cian, irrompibles de gris)

		MOV SI,0                         ;SI = numero de bloque (0 a 87)
		MOV AX,BRICKS_START_Y            ;AX = Y de la primera fila
		MOV BRICK_Y,AX                   ;empezar en la primera fila

		DRAW_BRICKS_ROW:
			MOV AX,BRICKS_START_X        ;AX = X de la primera columna
			MOV BRICK_X,AX               ;empezar en la primera columna
			MOV DI,0                     ;DI = columna (0 a 10)

		DRAW_BRICKS_COLUMN:
			MOV BL,BRICKS[SI]            ;que hay en este lugar? (0 = vacio, 1 = normal, 2 = irrompible, 3 a 6 = ladrillo)
			CMP BL,00h                   ;vacio?
			JE NEXT_BRICK_TO_DRAW        ;si: no dibujar nada
			CMP BL,03h                   ;ladrillo?
			JAE DRAW_BRICK_WALL          ;si es mayor o igual (sin signo): saltar a DRAW_BRICK_WALL
			CMP BL,02h                   ;irrompible?
			JNE DRAW_THIS_BRICK          ;no: BL = 1, se dibuja de color 1 (cian)
			MOV BL,03h                   ;si: se dibuja de color 3 (gris)
			DRAW_THIS_BRICK:
			CMP BRICK_STYLE,01h          ;bloques del menu (con sombra y brillo)?
			JNE DRAW_PLAIN_BRICK         ;si no son iguales: saltar a DRAW_PLAIN_BRICK
			CALL DRAW_FANCY_BRICK        ;dibujar el bloque con sombra
			JMP NEXT_BRICK_TO_DRAW       ;saltar a NEXT_BRICK_TO_DRAW
			DRAW_PLAIN_BRICK:
			CALL DRAW_ONE_BRICK          ;el color va en BL
			JMP NEXT_BRICK_TO_DRAW       ;saltar a NEXT_BRICK_TO_DRAW

			DRAW_BRICK_WALL:
			MOV BL,01h                   ;en el menu (bloques chiquitos) el ladrillo se ve como uno normal
			CMP BRICK_STYLE,01h          ;comparar estilo de bloque con 1
			JE DRAW_THIS_BRICK           ;si son iguales: saltar a DRAW_THIS_BRICK
			CALL DRAW_LADRILLO           ;en el juego: ladrillo con sus grietas

		NEXT_BRICK_TO_DRAW:
			INC SI                       ;siguiente bloque
			MOV AX,BRICK_STEP_X          ;AX = paso entre columnas
			ADD BRICK_X,AX               ;moverse a la derecha
			INC DI                       ;una columna mas
			CMP DI,BRICK_COLUMNS         ;ya hice las 11 columnas?
			JL DRAW_BRICKS_COLUMN        ;no: siguiente bloque de esta fila

			MOV AX,BRICK_STEP_Y          ;AX = paso entre filas
			ADD BRICK_Y,AX               ;bajar a la siguiente fila
			CMP SI,BRICK_COUNT           ;ya pase por los 88 lugares?
			JL DRAW_BRICKS_ROW           ;no: siguiente fila
		RET                              ;volver a quien lo llamo
	DRAW_BRICKS ENDP

	CHECK_BRICKS PROC NEAR               ;revisar si la pelota toca algun bloque

		MOV BRICK_HIT,00h                ;todavia no choco con ninguno
		MOV BRICK_BROKEN,00h             ;todavia no rompio ninguno
		MOV HIT_FROM_TOP,00h             ;choque arriba/abajo = 0
		MOV HIT_FROM_SIDE,00h            ;choque de lado = 0
		MOV SI,0                         ;SI = numero de bloque (0 a 87)
		MOV AX,BRICKS_START_Y            ;AX = Y de la primera fila
		MOV BRICK_Y,AX                   ;empezar en la primera fila

		CHECK_BRICKS_ROW:
			MOV AX,BRICKS_START_X        ;AX = X de la primera columna
			MOV BRICK_X,AX               ;empezar en la primera columna
			MOV DI,0                     ;DI = columna (0 a 10)

		CHECK_BRICKS_COLUMN:
			CMP BRICKS[SI],00h           ;hay un bloque aqui?
			JE NEXT_BRICK_TO_CHECK       ;no: pasar al siguiente

			CALL BALL_TOUCHES_BRICK      ;AL = 1 si la pelota toca este bloque
			CMP AL,01h                   ;comparar AL con 1
			JNE NEXT_BRICK_TO_CHECK      ;no lo toca: pasar al siguiente
			CALL HIT_BRICK               ;lo toca: ver de que lado choco y romperlo (si se puede)

		NEXT_BRICK_TO_CHECK:
			INC SI                       ;siguiente bloque
			MOV AX,BRICK_STEP_X          ;AX = paso entre columnas
			ADD BRICK_X,AX               ;moverse a la derecha
			INC DI                       ;una columna mas
			CMP DI,BRICK_COLUMNS         ;ya revise las 11 columnas?
			JL CHECK_BRICKS_COLUMN       ;no: siguiente bloque de esta fila

			MOV AX,BRICK_STEP_Y          ;AX = paso entre filas
			ADD BRICK_Y,AX               ;bajar a la siguiente fila
			CMP SI,BRICK_COUNT           ;ya revise los 88 lugares?
			JL CHECK_BRICKS_ROW          ;no: siguiente fila

		CMP BRICK_HIT,01h                ;choco con algun bloque?
		JNE CHECK_BRICKS_DONE            ;no: listo

;       Regresar la pelota a donde estaba antes de moverse, para que no se quede dentro del bloque
		MOV AX,BALL_PREV_X               ;AX = X anterior de la pelota
		MOV BALL_X,AX                    ;X de la pelota = AX
		MOV AX,BALL_PREV_Y               ;AX = Y anterior de la pelota
		MOV BALL_Y,AX                    ;Y de la pelota = AX

;       Rebotar segun el lado del choque
		CMP HIT_FROM_TOP,01h             ;choco arriba o abajo de un bloque?
		JNE CHECK_SIDE_BOUNCE            ;si no son iguales: saltar a CHECK_SIDE_BOUNCE
		NEG BALL_VELOCITY_Y              ;si: ahora va al reves en Y (arriba <-> abajo)
		CHECK_SIDE_BOUNCE:
		CMP HIT_FROM_SIDE,01h            ;choco con un lado de un bloque?
		JNE BRICK_BOUNCE_SOUND           ;si no son iguales: saltar a BRICK_BOUNCE_SOUND
		NEG BALL_VELOCITY_X              ;si: ahora va al reves en X (izquierda <-> derecha)

;       Sonido y puntaje
		BRICK_BOUNCE_SOUND:
		CMP BRICK_BROKEN,01h             ;rompio algun bloque?
		JE SOME_BRICK_BROKEN             ;si
		CALL SOUND_WALL                  ;no, solo toco bloques irrompibles: sonido de pared
		RET                              ;volver a quien lo llamo

		SOME_BRICK_BROKEN:
			CALL UPDATE_SCORE_TEXT       ;escribir el puntaje nuevo en el texto
			CALL SOUND_BRICK             ;sonido de bloque roto
			CMP BRICKS_LEFT,00h          ;quedan bloques normales?
			JNE CHECK_BRICKS_DONE        ;si: seguir jugando
			CALL LEVEL_COMPLETE          ;no: nivel terminado

		CHECK_BRICKS_DONE:
			RET                          ;volver a quien lo llamo
	CHECK_BRICKS ENDP

	HIT_BRICK PROC NEAR                  ;la pelota toca el bloque numero SI (columna DI), que esta en (BRICK_X, BRICK_Y)

		MOV BRICK_HIT,01h                ;hay que rebotar

;       De que lado choco? Se mira donde estaba la pelota ANTES de moverse:
;       si ya estaba a la misma altura que el bloque, llego por un lado (izquierdo o derecho);
;       si estaba mas arriba o mas abajo, llego por arriba o por abajo.
		MOV LAST_HIT_SIDE,00h            ;todavia no se sabe
		MOV AX,BALL_PREV_Y               ;AX = Y anterior de la pelota
		ADD AX,BALL_SIZE                 ;AX = AX + tamano de la pelota
		CMP AX,BRICK_Y                   ;comparar AX con Y del bloque
		JL HIT_TOP_OR_BOTTOM             ;antes estaba arriba del bloque
		MOV AX,BRICK_Y                   ;AX = Y del bloque
		ADD AX,BRICK_HEIGHT              ;AX = AX + alto del bloque
		CMP BALL_PREV_Y,AX               ;comparar Y anterior de la pelota con AX
		JG HIT_TOP_OR_BOTTOM             ;antes estaba abajo del bloque
		MOV HIT_FROM_SIDE,01h            ;estaba a la misma altura: choco de lado
		MOV LAST_HIT_SIDE,01h            ;golpe de lado = 1
		JMP CHECK_IF_BREAKABLE           ;saltar a CHECK_IF_BREAKABLE

		HIT_TOP_OR_BOTTOM:
			MOV HIT_FROM_TOP,01h         ;choco arriba o abajo

		CHECK_IF_BREAKABLE:
			CMP BRICKS[SI],02h           ;es irrompible?
			JE HIT_BRICK_DONE            ;si: solo rebota, no se rompe

		CALL DAMAGE_BRICK                ;normal: se rompe. Ladrillo: una grieta mas (o se rompe si ya no aguanta)
		CMP BALL_SPIKY,01h               ;la pelota tiene espinas?
		JNE HIT_BRICK_DONE               ;no: listo
		CALL BREAK_BRICK_BEHIND          ;si: romper tambien el bloque de atras

		HIT_BRICK_DONE:
			RET                          ;volver a quien lo llamo
	HIT_BRICK ENDP

	DAMAGE_BRICK PROC NEAR               ;golpe a un bloque que se puede romper: numero SI, en (BRICK_X, BRICK_Y)
		CMP BRICKS[SI],03h               ;es un ladrillo?
		JB DAMAGE_BREAKS_BRICK           ;no (es normal): se rompe de un golpe

;       Ladrillo: BRICKS[SI] - 2 = golpes que tendra contando este (3 -> 1, 4 -> 2 ...)
;       Aguanta tantos golpes como el numero del nivel. Ejemplo nivel 3: 3 -> 4 -> 5 -> se rompe
		MOV AL,BRICKS[SI]                ;AL = bloque (numero SI)
		SUB AL,02h                       ;AL = AL - 2
		CMP AL,CURRENT_LEVEL             ;ya llego a los golpes que aguanta?
		JAE DAMAGE_BREAKS_BRICK          ;si: se rompe
		INC BRICKS[SI]                   ;no: una grieta mas
		ADD SCORE,05h                    ;+5 puntos por grieta
		MOV BRICK_BROKEN,01h             ;(para que suene y se escriba el puntaje, como al romper)
		CALL DRAW_LADRILLO               ;dibujarlo otra vez con la grieta nueva
		RET                              ;volver a quien lo llamo

		DAMAGE_BREAKS_BRICK:
			CALL BREAK_ONE_BRICK         ;romper el bloque
			RET                          ;volver a quien lo llamo
	DAMAGE_BRICK ENDP

	DRAW_LADRILLO PROC NEAR              ;dibujar el ladrillo SI en (BRICK_X, BRICK_Y) con una grieta por cada golpe que ya recibio
		PUSH SI                          ;DRAW_BITMAP usa SI y DI (y quien llama los necesita)
		PUSH DI                          ;guardar DI en la pila
		MOV AL,BRICKS[SI]                ;AL = bloque (numero SI)
		SUB AL,03h                       ;AL = golpes que ya recibio (0 a 3) = grietas
		MOV LADRILLO_CRACKS,AL           ;grietas que faltan = AL

		MOV AX,BRICK_X                   ;AX = X del bloque
		MOV BITMAP_X,AX                  ;X del dibujo = AX
		MOV AX,BRICK_Y                   ;AX = Y del bloque
		MOV BITMAP_Y,AX                  ;Y del dibujo = AX
		MOV BITMAP_WIDTH,1Ah             ;26 x 8
		MOV BITMAP_HEIGHT,08h            ;alto del dibujo = 8
		MOV SQUARE_WIDTH,01h             ;pixel por pixel
		MOV SQUARE_HEIGHT,01h            ;alto del cuadrito = 1
		LEA SI,LADRILLO_PICTURE          ;SI = direccion del dibujo del ladrillo
		CALL DRAW_BITMAP                 ;el ladrillo sano

		LEA AX,CRACK_1                   ;AX = direccion de la primera grieta
		MOV CRACK_POINTER,AX             ;empezar por la primera grieta
		NEXT_LADRILLO_CRACK:
			CMP LADRILLO_CRACKS,00h      ;faltan grietas?
			JE LADRILLO_DONE             ;si son iguales: saltar a LADRILLO_DONE
			MOV SI,CRACK_POINTER         ;SI = direccion de la grieta
			CALL DRAW_BITMAP             ;dibujar esta grieta encima
			ADD CRACK_POINTER,00D0h      ;la siguiente esta 208 bytes despues (26 x 8)
			DEC LADRILLO_CRACKS          ;grietas que faltan - 1
			JMP NEXT_LADRILLO_CRACK      ;saltar a NEXT_LADRILLO_CRACK

		LADRILLO_DONE:
		POP DI                           ;recuperar DI de la pila
		POP SI                           ;recuperar SI de la pila
		RET                              ;volver a quien lo llamo
	DRAW_LADRILLO ENDP
	BREAK_ONE_BRICK PROC NEAR            ;romper el bloque normal numero SI, que esta en (BRICK_X, BRICK_Y)

		MOV BRICKS[SI],00h               ;ahora este lugar esta vacio
		CALL CLEAR_BRICK_AREA            ;borrarlo de la pantalla (con su sombra) y volver a pintar el fondo
		MOV BRICK_BROKEN,01h             ;anotar que se rompio un bloque
		ADD SCORE,0Ah                    ;+10 puntos
		DEC BRICKS_LEFT                  ;un bloque menos
		CALL TRY_DROP_CAPSULE            ;ver si cae una capsula (espada o vida extra)
		RET                              ;volver a quien lo llamo
	BREAK_ONE_BRICK ENDP

	BREAK_BRICK_BEHIND PROC NEAR         ;pelota con espinas: golpear tambien el bloque que esta detras del que se golpeo
	                                     ;(SI = bloque golpeado, DI = su columna; la rejilla tiene 11 columnas)
		PUSH SI                          ;guardar todo lo que usa CHECK_BRICKS para seguir revisando
		PUSH BRICK_X                     ;guardar X del bloque en la pila
		PUSH BRICK_Y                     ;guardar Y del bloque en la pila

		CMP LAST_HIT_SIDE,01h            ;se golpeo de lado?
		JE BEHIND_SIDEWAYS               ;si: el de atras esta en la misma fila

;       Golpe arriba o abajo: el de atras esta en la fila de arriba o de abajo
		CMP BALL_VELOCITY_Y,00h          ;la pelota baja? (todavia no rebota)
		JG BEHIND_BELOW                  ;si: el de atras esta abajo
		CMP SI,BRICK_COLUMNS             ;sube: es la primera fila? (SI menor que 11)
		JL BEHIND_DONE                   ;si: no hay fila arriba
		SUB SI,BRICK_COLUMNS             ;una fila arriba = 11 bloques antes
		MOV AX,BRICK_STEP_Y              ;AX = paso entre filas
		SUB BRICK_Y,AX                   ;Y del bloque - AX
		JMP BEHIND_BREAK                 ;saltar a BEHIND_BREAK

		BEHIND_BELOW:
		MOV AX,SI                        ;AX = SI
		ADD AX,BRICK_COLUMNS             ;una fila abajo = 11 bloques despues
		CMP AX,BRICK_COUNT               ;se sale de la rejilla?
		JGE BEHIND_DONE                  ;si: no hay fila abajo
		MOV SI,AX                        ;SI = AX
		MOV AX,BRICK_STEP_Y              ;AX = paso entre filas
		ADD BRICK_Y,AX                   ;Y del bloque + AX
		JMP BEHIND_BREAK                 ;saltar a BEHIND_BREAK

;       Golpe de lado: el de atras esta a la izquierda o a la derecha
		BEHIND_SIDEWAYS:
		CMP BALL_VELOCITY_X,00h          ;la pelota va a la derecha?
		JG BEHIND_RIGHT                  ;si es mayor: saltar a BEHIND_RIGHT
		CMP DI,00h                       ;va a la izquierda: es la primera columna?
		JE BEHIND_DONE                   ;si: no hay nada a la izquierda
		DEC SI                           ;un bloque a la izquierda
		MOV AX,BRICK_STEP_X              ;AX = paso entre columnas
		SUB BRICK_X,AX                   ;X del bloque - AX
		JMP BEHIND_BREAK                 ;saltar a BEHIND_BREAK

		BEHIND_RIGHT:
		MOV AX,BRICK_COLUMNS             ;AX = columnas (11)
		DEC AX                           ;AX = 10 (ultima columna)
		CMP DI,AX                        ;es la ultima columna?
		JE BEHIND_DONE                   ;si: no hay nada a la derecha
		INC SI                           ;un bloque a la derecha
		MOV AX,BRICK_STEP_X              ;AX = paso entre columnas
		ADD BRICK_X,AX                   ;X del bloque + AX

		BEHIND_BREAK:
		CMP BRICKS[SI],00h               ;esta vacio?
		JE BEHIND_DONE                   ;si: nada que romper
		CMP BRICKS[SI],02h               ;es irrompible?
		JE BEHIND_DONE                   ;si: tampoco
		CALL DAMAGE_BRICK                ;normal: se rompe. Ladrillo: una grieta mas

		BEHIND_DONE:
		POP BRICK_Y                      ;recuperar todo (al reves de como se guardo)
		POP BRICK_X                      ;recuperar X del bloque de la pila
		POP SI                           ;recuperar SI de la pila
		RET                              ;volver a quien lo llamo
	BREAK_BRICK_BEHIND ENDP

	BALL_TOUCHES_BRICK PROC NEAR         ;AL = 1 si la pelota toca el bloque (BRICK_X, BRICK_Y), si no AL = 0

;       Choque de rectangulos. Aqui se cuenta tambien si solo se tocan por el borde (JL / JG),
;       porque si la pelota se pinta encima del borde del bloque, al borrarla le haria un hueco
		MOV AX,BALL_X                    ;AX = X de la pelota
		ADD AX,BALL_SIZE                 ;AX = AX + tamano de la pelota
		CMP AX,BRICK_X                   ;comparar AX con X del bloque
		JL BALL_DOES_NOT_TOUCH           ;la pelota esta a la izquierda del bloque

		MOV AX,BRICK_X                   ;AX = X del bloque
		ADD AX,BRICK_WIDTH               ;AX = AX + ancho del bloque
		CMP BALL_X,AX                    ;comparar X de la pelota con AX
		JG BALL_DOES_NOT_TOUCH           ;la pelota esta a la derecha del bloque

		MOV AX,BALL_Y                    ;AX = Y de la pelota
		ADD AX,BALL_SIZE                 ;AX = AX + tamano de la pelota
		CMP AX,BRICK_Y                   ;comparar AX con Y del bloque
		JL BALL_DOES_NOT_TOUCH           ;la pelota esta arriba del bloque

		MOV AX,BRICK_Y                   ;AX = Y del bloque
		ADD AX,BRICK_HEIGHT              ;AX = AX + alto del bloque
		CMP BALL_Y,AX                    ;comparar Y de la pelota con AX
		JG BALL_DOES_NOT_TOUCH           ;la pelota esta abajo del bloque

		MOV AL,01h                       ;si la toca
		RET                              ;volver a quien lo llamo

		BALL_DOES_NOT_TOUCH:
			MOV AL,00h                   ;no la toca
			RET                          ;volver a quien lo llamo
	BALL_TOUCHES_BRICK ENDP

	DRAW_UI PROC NEAR                    ;arriba: palabras en gris y numeros en cian (las vidas son corazones: DRAW_LIVES_HEARTS)

;       Puntaje (fila 1): 'SCORE:' en la columna 1 y los 4 digitos en cian en la columna 8
		MOV DH,01h                       ;fila 1
		MOV DL,01h                       ;columna 1
		LEA SI,TEXT_SCORE_LABEL          ;SI = direccion del texto 'SCORE:'
		CALL PRINT_TEXT                  ;escribir el texto
		MOV DH,01h                       ;fila 1
		MOV DL,08h                       ;columna 8
		LEA SI,TEXT_SCORE+7              ;los digitos estan en la posicion 7 de 'SCORE: 0000'
		MOV BL,01h                       ;cian
		CALL PRINT_TEXT_COLOR            ;escribir el texto de color

;       En el nivel 5 dice BOSS en magenta (al lado esta la barra de vida del jefe)
		CMP CURRENT_LEVEL,05h            ;comparar nivel actual con 5
		JNE DRAW_UI_LEVEL                ;si no son iguales: saltar a DRAW_UI_LEVEL
		MOV DH,01h                       ;fila 1
		MOV DL,0Dh                       ;columna 13
		LEA SI,TEXT_BOSS                 ;SI = direccion del texto 'BOSS'
		MOV BL,02h                       ;magenta
		CALL PRINT_TEXT_COLOR            ;escribir el texto de color
		RET                              ;volver a quien lo llamo

;       Nivel (fila 1): 'LEVEL:' en la columna 16 y el numero en cian en la columna 23
		DRAW_UI_LEVEL:
		MOV DH,01h                       ;fila 1
		MOV DL,10h                       ;columna 16
		LEA SI,TEXT_LEVEL_LABEL          ;SI = direccion del texto 'LEVEL:'
		CALL PRINT_TEXT                  ;escribir el texto
		MOV DH,01h                       ;fila 1
		MOV DL,17h                       ;columna 23
		LEA SI,TEXT_LEVEL+7              ;el numero esta en la posicion 7 de 'LEVEL: 1'
		MOV BL,01h                       ;BL = 1
		CALL PRINT_TEXT_COLOR            ;escribir el texto de color
		RET                              ;volver a quien lo llamo
	DRAW_UI ENDP

	UPDATE_SCORE_TEXT PROC NEAR          ;escribir el numero SCORE dentro de TEXT_SCORE (4 digitos)

;       Se divide el puntaje entre 10 una y otra vez: cada resto es un digito,
;       empezando por el de la derecha. Ejemplo: 120 -> restos 0, 2, 1, 0 -> '0120'
		MOV AX,SCORE                     ;numero a convertir
		MOV BX,0Ah                       ;vamos a dividir entre 10
		MOV SI,0Ah                       ;posicion del ultimo digito ('SCORE: ' ocupa 0 a 6, los digitos 7 a 10)

		NEXT_SCORE_DIGIT:
			MOV DX,0                     ;DIV divide DX:AX, asi que DX debe estar en cero
			DIV BX                       ;AX = AX / 10, DX = resto (el digito de la derecha)
			ADD DL,30h                   ;numero -> caracter ASCII ('0' a '9')
			MOV TEXT_SCORE[SI],DL        ;guardarlo en el texto
			DEC SI                       ;moverse al digito de la izquierda
			CMP SI,07h                   ;ya escribi los 4 digitos?
			JGE NEXT_SCORE_DIGIT         ;no: seguir

		RET                              ;volver a quien lo llamo
	UPDATE_SCORE_TEXT ENDP

	UPDATE_LEVEL_TEXT PROC NEAR          ;escribir el numero CURRENT_LEVEL dentro de TEXT_LEVEL

		MOV AL,CURRENT_LEVEL             ;por ejemplo 2
		ADD AL,30h                       ;numero -> caracter ASCII ('2')
		MOV [TEXT_LEVEL+7],AL            ;posicion 7 del texto ('LEVEL: ' ocupa 0 a 6)

		RET                              ;volver a quien lo llamo
	UPDATE_LEVEL_TEXT ENDP

	DRAW_GAME_OVER_MENU PROC NEAR        ;pantalla final: carita, GAME OVER (o YOU WIN!) grande, puntaje y opciones

		CMP GAME_WON,01h                 ;gano?
		JE KEEP_VICTORY_MUSIC             ;si: sigue la musica de victoria
		CALL STOP_MUSIC                  ;no: silencio
		KEEP_VICTORY_MUSIC:

		CALL CLEAR_SCREEN                ;borrar la pantalla antes de mostrar el menu

;       Carita arriba y centrada: triste si perdio, con lentes de sol si gano
		CMP GAME_WON,01h                 ;gano?
		JE DRAW_WIN_FACE                 ;si: carita con lentes

;       Carita triste: 23 x 19 cuadritos de 3 x 3 pixeles = 69 x 57 -> X = (320 - 69) / 2 = 125
		LEA SI,SAD_FACE                  ;SI = direccion de la carita triste
		MOV BITMAP_WIDTH,17h             ;23 cuadritos de ancho
		MOV BITMAP_HEIGHT,13h            ;19 cuadritos de alto
		MOV SQUARE_WIDTH,03h             ;cuadritos de 3 x 3
		MOV SQUARE_HEIGHT,03h            ;alto del cuadrito = 3
		MOV BITMAP_X,7Dh                 ;X = 125
		JMP DRAW_FINAL_FACE              ;saltar a DRAW_FINAL_FACE

;       Carita con lentes: 15 x 15 cuadritos de 5 x 4 pixeles = 75 x 60 -> X = (320 - 75) / 2 = 122
;       (5 de ancho y 4 de alto porque en este modo los pixeles se ven un poco mas altos que anchos)
		DRAW_WIN_FACE:
		LEA SI,COOL_FACE                 ;SI = direccion de la carita con lentes
		MOV BITMAP_WIDTH,0Fh             ;15 cuadritos de ancho
		MOV BITMAP_HEIGHT,0Fh            ;15 cuadritos de alto
		MOV SQUARE_WIDTH,05h             ;cuadritos de 5 x 4
		MOV SQUARE_HEIGHT,04h            ;alto del cuadrito = 4
		MOV BITMAP_X,7Ah                 ;X = 122

		DRAW_FINAL_FACE:
		MOV BITMAP_Y,18h                 ;Y = 24
		MOV BL,03h                       ;color 3 = blanco (gris claro)
		CALL DRAW_BITMAP                 ;dibujar el dibujo

;       Titulo con letras grandes: cada punto de la letra es un cuadrito de 3 x 3 (letra de 24 x 24 pixeles)
		MOV SQUARE_WIDTH,03h             ;ancho del cuadrito = 3
		MOV SQUARE_HEIGHT,03h            ;alto del cuadrito = 3
		MOV BITMAP_Y,5Ch                 ;Y = 92 (debajo de la carita)
		MOV BITMAP_X,34h                 ;'GAME OVER' = 9 letras x 24 = 216 -> X = (320 - 216) / 2 = 52
		LEA SI,TEXT_GAME_OVER_TITLE      ;'GAME OVER'
		CMP GAME_WON,01h                 ;gano?
		JNE DRAW_FINAL_TITLE             ;no: dejar 'GAME OVER'
		MOV BITMAP_X,40h                 ;'YOU WIN!' = 8 letras x 24 = 192 -> X = (320 - 192) / 2 = 64
		LEA SI,TEXT_YOU_WIN              ;si: 'YOU WIN!'
		DRAW_FINAL_TITLE:
		MOV BL,02h                       ;color 2 = magenta
		CALL DRAW_BIG_TEXT               ;escribir con letras grandes

;       Puntaje y nivel debajo del titulo (fila 16, centrados)
		MOV DH,10h                       ;fila 16
		MOV DL,0Ah                       ;columna 10
		LEA SI,TEXT_SCORE                ;'SCORE: 0180'
		CALL PRINT_TEXT                  ;escribir el texto

		MOV DH,10h                       ;fila 16
		MOV DL,17h                       ;columna 23
		LEA SI,TEXT_LEVEL                ;'LEVEL: 1'
		CALL PRINT_TEXT                  ;escribir el texto

;       Opciones
		MOV DH,13h                       ;fila 19
		MOV DL,0Ah                       ;columna 10
		LEA SI,TEXT_GAME_OVER_PLAY_AGAIN ;'Press R to play again'
		CALL PRINT_TEXT                  ;escribir el texto

		MOV DH,15h                       ;fila 21
		MOV DL,06h                       ;columna 6
		LEA SI,TEXT_GAME_OVER_MAIN_MENU  ;'Press E to exit to main menu'
		CALL PRINT_TEXT                  ;escribir el texto

;       Esperar una tecla (con la musica sonando)
		GAME_OVER_WAIT_KEY:
		CALL UPDATE_MUSIC                ;seguir la musica
		MOV AH,01h                       ;AH = 01h: hay una tecla? (ZF = 1 si no hay)
		INT 16h                          ;hay una tecla?
		JZ GAME_OVER_WAIT_KEY            ;no: seguir esperando
		MOV AH,00h                       ;AH = 00h: sacar la tecla (AH = codigo, AL = letra)
		INT 16h                          ;AL = la tecla

;       Si la tecla es 'R' o 'r', reiniciar el juego
		CMP AL,'R'                       ;comparar AL con 'R'
		JE RESTART_GAME                  ;si son iguales: saltar a RESTART_GAME
		CMP AL,'r'                       ;comparar AL con 'r'
		JE RESTART_GAME                  ;si son iguales: saltar a RESTART_GAME
;       Si la tecla es 'E' o 'e', volver al menu principal
		CMP AL,'E'                       ;comparar AL con 'E'
		JE EXIT_TO_MAIN_MENU             ;si son iguales: saltar a EXIT_TO_MAIN_MENU
		CMP AL,'e'                       ;comparar AL con 'e'
		JE EXIT_TO_MAIN_MENU             ;si son iguales: saltar a EXIT_TO_MAIN_MENU
		JMP GAME_OVER_WAIT_KEY           ;otra tecla: seguir esperando

		RESTART_GAME:
			MOV GAME_ACTIVE,01h          ;juego activo = 1
			CALL START_NEW_GAME          ;pantalla limpia, bloques nuevos, pelota y paleta al centro
			RET                          ;volver a quien lo llamo

		EXIT_TO_MAIN_MENU:
			MOV GAME_ACTIVE,00h          ;juego activo = 0
			MOV CURRENT_SCENE,00h        ;escena actual = 0
			RET                          ;volver a quien lo llamo

	DRAW_GAME_OVER_MENU ENDP

	DRAW_MAIN_MENU PROC NEAR             ;pantalla de inicio: marco, estrellas, ARKANOID, DANI de bloques, la frase,
	                                     ;caja con las opciones y los controles; despues la frase parpadea
		CALL STOP_MUSIC                  ;parar la musica que venia sonando
		CALL CLEAR_SCREEN                ;borrar la pantalla
		CALL DRAW_MENU_STARS             ;estrellitas de fondo
		LEA SI,FRAME_RECTS               ;SI = direccion de lista del marco
		CALL DRAW_RECT_LIST              ;marco cian con esquinas magenta
		LEA SI,MENU_RECTS                ;SI = direccion de lista del menu
		CALL DRAW_RECT_LIST              ;lineas del titulo, caja de opciones y paleta de adorno

;       Pelota de adorno encima de la paleta
		MOV BITMAP_X,9Eh                 ;X = 158
		MOV BITMAP_Y,0AEh                ;Y = 174
		MOV BITMAP_WIDTH,05h             ;ancho del dibujo = 5
		MOV BITMAP_HEIGHT,05h            ;alto del dibujo = 5
		MOV SQUARE_WIDTH,01h             ;ancho del cuadrito = 1
		MOV SQUARE_HEIGHT,01h            ;alto del cuadrito = 1
		LEA SI,BALL_PICTURE              ;SI = direccion del dibujo de la pelota
		CALL DRAW_BITMAP                 ;dibujar el dibujo

;       Titulo letra por letra (maquina de escribir): un pitido por letra
		MOV LETTER_DELAY,02h             ;2 ticks por letra (110 ms)
		MOV WORD_DELAY,00h               ;sin pausa en los espacios
		MOV DH,01h                       ;fila 1
		MOV DL,10h                       ;columna 16
		LEA SI,TEXT_MAIN_MENU_TITLE      ;'ARKANOID'
		MOV BL,03h                       ;color 3 = blanco
		CALL TYPE_TEXT                   ;escribir el texto letra por letra

;       Los 4 niveles en chiquito, una letra a la vez: D A N I
		CALL DRAW_MENU_LETTERS           ;dibujar las letras DANI

;       La frase palabra por palabra
		MOV LETTER_DELAY,00h             ;las letras de una palabra salen de una
		MOV WORD_DELAY,06h               ;6 ticks (330 ms) despues de cada palabra
		MOV DH,09h                       ;fila 9 (debajo de DANI)
		MOV DL,0Ah                       ;columna 10
		LEA SI,TEXT_MAIN_MENU_MOTTO      ;'NO FEAR, NO LIMITS!'
		MOV BL,02h                       ;color 2 = magenta (rosado)
		CALL TYPE_TEXT                   ;escribir el texto letra por letra

;       Opciones y controles
		MOV MENU_OPTION,00h              ;empieza elegido START GAME
		CALL DRAW_MENU_OPTIONS           ;dibujar START y EXIT
		MOV AX,0003h                     ;AX = 3
		CALL WAIT_TICKS                  ;esperar AX ticks
		CALL DRAW_MENU_CONTROLS          ;dibujar los controles
		LEA SI,MUSIC_MENU                ;SI = direccion de la cancion del menu
		CALL PLAY_MUSIC                  ;musica del menu (suena mientras se espera la tecla)

		MOV MOTTO_COLOR,02h              ;la frase empieza visible (rosada)

;       Esperar una tecla mientras la frase parpadea
		MAIN_MENU_WAIT_FOR_KEY:
			MOV AH,01h                   ;AH = 01h: hay una tecla? (ZF = 1 si no hay)
			INT 16h                      ;hay una tecla esperando? (no la saca)
			JNZ MAIN_MENU_READ_KEY       ;si: leerla

			MOV AX,0007h                 ;AX = 7
			CALL WAIT_TICKS              ;esperar 7 ticks (casi medio segundo)
			XOR MOTTO_COLOR,02h          ;cambiar el color: 2 (rosado) -> 0 (negro) -> 2 ...
			MOV DH,09h                   ;fila 9
			MOV DL,0Ah                   ;columna 10
			LEA SI,TEXT_MAIN_MENU_MOTTO  ;SI = direccion del texto 'NO FEAR, NO LIMITS!'
			MOV BL,MOTTO_COLOR           ;con color 0 la frase desaparece, con color 2 aparece
			CALL PRINT_TEXT_COLOR        ;escribir el texto de color
			JMP MAIN_MENU_WAIT_FOR_KEY   ;saltar a MAIN_MENU_WAIT_FOR_KEY

		MAIN_MENU_READ_KEY:
			MOV AH,00h                   ;sacar la tecla
			INT 16h                      ;AL = la tecla (ASCII), AH = codigo de la tecla

			CMP AH,48h                   ;flecha arriba
			JE MENU_GO_UP                ;si son iguales: saltar a MENU_GO_UP
			CMP AH,50h                   ;flecha abajo
			JE MENU_GO_DOWN              ;si son iguales: saltar a MENU_GO_DOWN
			CMP AL,0Dh                   ;ENTER: la opcion elegida
			JE MENU_ENTER                ;si son iguales: saltar a MENU_ENTER
			CMP AL,'S'                   ;comparar AL con 'S'
			JE START_GAME                ;si son iguales: saltar a START_GAME
			CMP AL,'s'                   ;comparar AL con 's'
			JE START_GAME                ;si son iguales: saltar a START_GAME
			CMP AL,'E'                   ;comparar AL con 'E'
			JE EXIT_GAME                 ;si son iguales: saltar a EXIT_GAME
			CMP AL,'e'                   ;comparar AL con 'e'
			JE EXIT_GAME                 ;si son iguales: saltar a EXIT_GAME
			JMP MAIN_MENU_WAIT_FOR_KEY   ;otra tecla: seguir esperando

		MENU_GO_UP:
			MOV MENU_OPTION,00h          ;opcion del menu = 0
			JMP MENU_OPTION_CHANGED      ;saltar a MENU_OPTION_CHANGED
		MENU_GO_DOWN:
			MOV MENU_OPTION,01h          ;opcion del menu = 1
		MENU_OPTION_CHANGED:
			CALL DRAW_MENU_OPTIONS       ;mover la barra cian
			MOV AX,TONE_TYPE             ;AX = tono de maquina de escribir
			MOV CL,01h                   ;CL = 1
			CALL PLAY_SOUND              ;pitido
			MOV AX,0001h                 ;AX = 1
			CALL WAIT_TICKS              ;esperar AX ticks
			CALL SPEAKER_OFF             ;apagar el parlante
			JMP MAIN_MENU_WAIT_FOR_KEY   ;saltar a MAIN_MENU_WAIT_FOR_KEY

		MENU_ENTER:
			CMP MENU_OPTION,00h          ;comparar opcion del menu con 0
			JE START_GAME                ;si son iguales: saltar a START_GAME
			JMP EXIT_GAME                ;saltar a EXIT_GAME

		START_GAME:
			MOV CURRENT_SCENE,01h        ;pasar a la escena del juego
			MOV GAME_ACTIVE,01h          ;juego activo = 1
			CALL START_NEW_GAME          ;pantalla limpia, bloques nuevos, pelota y paleta al centro
			RET                          ;volver a quien lo llamo

		EXIT_GAME:
			MOV EXITING_GAME,01h         ;el ciclo principal termina el programa
			RET                          ;volver a quien lo llamo
	DRAW_MAIN_MENU ENDP

	PRINT_TEXT PROC NEAR                 ;escribir un texto: DH = fila, DL = columna, SI = direccion del texto

		MOV AH,02h                       ;mover el cursor a la fila DH, columna DL
		MOV BH,00h                       ;pagina 0
		INT 10h                          ;BIOS video: mover el cursor a la fila DH, columna DL

		MOV DX,SI                        ;DX apunta al texto (asi lo pide el DOS)
		MOV AH,09h                       ;DOS: escribir un texto en la pantalla
		INT 21h                          ;DOS: escribir el texto al que apunta DX (hasta el $)

		RET                              ;volver a quien lo llamo
	PRINT_TEXT ENDP

	DRAW_MENU_LETTERS PROC NEAR          ;dibujar los 4 niveles en chiquito, uno por uno con un pitido: D A N I

;       Bloques chiquitos (al final se regresan a su tamano normal)
		MOV BRICK_STYLE,01h              ;con sombra magenta y brillo
		MOV BRICK_WIDTH,05h              ;5 -> se pintan 6 pixeles de ancho
		MOV BRICK_HEIGHT,04h             ;4 -> se pintan 5 pixeles de alto
		MOV BRICK_STEP_X,07h             ;de un bloque al siguiente en X (7 = 6 + 1 de espacio)
		MOV BRICK_STEP_Y,06h             ;de una fila a la siguiente en Y (6 = 5 + 1 de espacio)
		MOV BRICKS_START_X,06h           ;la primera letra empieza en X = 6
		MOV BRICKS_START_Y,18h           ;las letras empiezan en Y = 24

		MOV CURRENT_LEVEL,01h            ;empezar por el nivel 1 (la D)

		DRAW_NEXT_MENU_LETTER:
			CALL LOAD_LEVEL              ;copiar el nivel en BRICKS
			CALL DRAW_BRICKS             ;dibujarlo con los bloques chiquitos
			MOV AX,0005h                 ;pitido y pausa de 5 ticks: las letras salen una por una
			CALL TYPE_PAUSE              ;pitido y pausa
			ADD BRICKS_START_X,4Dh       ;la siguiente letra 77 pixeles a la derecha (11 columnas x 7)
			INC CURRENT_LEVEL            ;siguiente nivel (letra)
			CMP CURRENT_LEVEL,04h        ;ya dibuje los 4?
			JLE DRAW_NEXT_MENU_LETTER    ;no: seguir

;       Regresar los bloques a su tamano normal para el juego
		MOV BRICK_STYLE,00h              ;bloques normales otra vez
		MOV BRICK_WIDTH,19h              ;26 pixeles
		MOV BRICK_HEIGHT,07h             ;8 pixeles
		MOV BRICK_STEP_X,1Ch             ;28
		MOV BRICK_STEP_Y,0Ch             ;12
		MOV BRICKS_START_X,07h           ;7
		MOV BRICKS_START_Y,1Ch           ;28
		RET                              ;volver a quien lo llamo
	DRAW_MENU_LETTERS ENDP

	PRINT_TEXT_COLOR PROC NEAR           ;escribir un texto de color: DH = fila, DL = columna, SI = texto, BL = color (1, 2 o 3)

		MOV AH,02h                       ;mover el cursor a la fila DH, columna DL
		MOV BH,00h                       ;pagina 0
		INT 10h                          ;BIOS video: mover el cursor a la fila DH, columna DL

		PRINT_NEXT_LETTER:
			MOV AL,[SI]                  ;leer una letra del texto
			CMP AL,'$'                   ;se acabo el texto?
			JE PRINT_TEXT_COLOR_DONE     ;si: salir
			MOV AH,0Eh                   ;BIOS: escribir una letra y mover el cursor a la derecha
			MOV BH,00h                   ;pagina 0 (en modo grafico, BL = color de la letra)
			INT 10h                      ;BIOS video: escribir la letra AL con el color BL
			INC SI                       ;siguiente letra
			JMP PRINT_NEXT_LETTER        ;saltar a PRINT_NEXT_LETTER

		PRINT_TEXT_COLOR_DONE:
			RET                          ;volver a quien lo llamo
	PRINT_TEXT_COLOR ENDP

	WAIT_TICKS PROC NEAR                 ;esperar AX ticks del reloj de la PC (1 tick = 55 ms, 18.2 ticks por segundo)
	                                     ;si se presiona una tecla deja de esperar (asi la animacion se puede saltar)
		MOV WAIT_COUNT,AX                ;cuantos ticks esperar
		MOV AH,00h                       ;BIOS reloj: leer los ticks
		INT 1Ah                          ;CX:DX = ticks desde la medianoche (el timer 8253 los cuenta solo)
		MOV WAIT_START,DX                ;guardar cuando empezamos

		WAIT_TICKS_LOOP:
			CALL UPDATE_MUSIC            ;la musica sigue mientras se espera
			CMP WAIT_SKIPPABLE,01h       ;se puede saltar con una tecla?
			JNE WAIT_TICKS_CHECK_TIME    ;no: solo mirar el reloj
			MOV AH,01h                   ;AH = 01h: hay una tecla? (ZF = 1 si no hay)
			INT 16h                      ;hay una tecla esperando?
			JNZ WAIT_TICKS_DONE          ;si: no esperar mas (la tecla se queda guardada para el menu)
			WAIT_TICKS_CHECK_TIME:
			MOV AH,00h                   ;AH = 00h: CX:DX = ticks desde la medianoche
			INT 1Ah                      ;DX = ticks de ahora
			SUB DX,WAIT_START            ;DX = ticks que ya pasaron
			CMP DX,WAIT_COUNT            ;ya pasaron todos?
			JB WAIT_TICKS_LOOP           ;no: seguir esperando (JB = saltar si es menor, sin signo)

		WAIT_TICKS_DONE:
			RET                          ;volver a quien lo llamo
	WAIT_TICKS ENDP

	TYPE_PAUSE PROC NEAR                 ;si AX no es 0: pitido de 1 tick y esperar el resto (AX - 1 ticks)
		CMP AX,0000h                     ;hay que hacer pausa?
		JE TYPE_PAUSE_DONE               ;no

		PUSH AX                          ;guardar los ticks
		MOV AX,TONE_TYPE                 ;tono del pitido
		MOV CL,01h                       ;CL = 1
		CALL PLAY_SOUND                  ;encender el parlante
		MOV AX,0001h                     ;AX = 1
		CALL WAIT_TICKS                  ;1 tick de pitido
		CALL SPEAKER_OFF                 ;apagar el parlante
		POP AX                           ;recuperar AX de la pila
		DEC AX                           ;ya se espero 1 tick
		CALL WAIT_TICKS                  ;esperar el resto

		TYPE_PAUSE_DONE:
			RET                          ;volver a quien lo llamo
	TYPE_PAUSE ENDP

	TYPE_TEXT PROC NEAR                  ;escribir un texto poco a poco: DH = fila, DL = columna, SI = texto, BL = color
	                                     ;LETTER_DELAY = ticks despues de cada letra, WORD_DELAY = ticks despues de cada palabra
		MOV AH,02h                       ;mover el cursor a la fila DH, columna DL
		MOV BH,00h                       ;BH = 0
		INT 10h                          ;BIOS video: mover el cursor a la fila DH, columna DL

		TYPE_NEXT_CHARACTER:
			MOV AL,[SI]                  ;leer un caracter
			CMP AL,'$'                   ;se acabo el texto?
			JE TYPE_TEXT_END             ;si

			MOV AH,0Eh                   ;BIOS: escribir el caracter (BL = color) y mover el cursor
			MOV BH,00h                   ;BH = 0
			INT 10h                      ;BIOS video: escribir la letra AL con el color BL

			MOV AL,[SI]                  ;volver a leer el caracter
			INC SI                       ;siguiente caracter
			CMP AL,' '                   ;era un espacio?
			JE TYPE_END_OF_WORD          ;si: termino una palabra

			MOV AX,LETTER_DELAY          ;era una letra: pausa de letra
			CALL TYPE_PAUSE              ;pitido y pausa
			JMP TYPE_NEXT_CHARACTER      ;saltar a TYPE_NEXT_CHARACTER

		TYPE_END_OF_WORD:
			MOV AX,WORD_DELAY            ;pausa de palabra
			CALL TYPE_PAUSE              ;pitido y pausa
			JMP TYPE_NEXT_CHARACTER      ;saltar a TYPE_NEXT_CHARACTER

		TYPE_TEXT_END:
			MOV AX,WORD_DELAY            ;la ultima palabra tambien tiene su pausa
			CALL TYPE_PAUSE              ;pitido y pausa
			RET                          ;volver a quien lo llamo
	TYPE_TEXT ENDP

	DRAW_SQUARE PROC NEAR                ;pintar un cuadrito de SQUARE_WIDTH x SQUARE_HEIGHT en (SQUARE_X, SQUARE_Y) con el color de BL

		MOV CX,SQUARE_X                  ;columna inicial (X)
		MOV DX,SQUARE_Y                  ;fila inicial (Y)

		DRAW_SQUARE_PIXEL:
			MOV AH,0Ch                   ;pintar un pixel
			MOV AL,BL                    ;el color viene en BL
			MOV BH,00h                   ;pagina 0
			INT 10h                      ;BIOS video: pintar el pixel (CX, DX) con el color AL

			INC CX                       ;siguiente columna
			MOV AX,CX                    ;ya pinte todo el ancho?
			SUB AX,SQUARE_X              ;AX = AX - X del cuadrito
			CMP AX,SQUARE_WIDTH          ;comparar AX con ancho del cuadrito
			JL DRAW_SQUARE_PIXEL         ;no: seguir (con JL se pintan exactamente SQUARE_WIDTH pixeles)

			MOV CX,SQUARE_X              ;volver a la primera columna
			INC DX                       ;bajar una fila
			MOV AX,DX                    ;ya pinte todo el alto?
			SUB AX,SQUARE_Y              ;AX = AX - Y del cuadrito
			CMP AX,SQUARE_HEIGHT         ;comparar AX con alto del cuadrito
			JL DRAW_SQUARE_PIXEL         ;no: seguir con la siguiente fila

		RET                              ;volver a quien lo llamo
	DRAW_SQUARE ENDP

	DRAW_BITMAP PROC NEAR                ;dibujar un dibujo hecho con letras: '.' = vacio, 'X' = color de BL, '0' a '3' = ese color
	                                     ;SI = el dibujo, mide BITMAP_WIDTH x BITMAP_HEIGHT, esquina en (BITMAP_X, BITMAP_Y), BL = color
		MOV AX,BITMAP_Y                  ;AX = Y del dibujo
		MOV SQUARE_Y,AX                  ;empezar en la primera fila
		MOV AX,BITMAP_HEIGHT             ;AX = alto del dibujo
		MOV BITMAP_ROWS_LEFT,AX          ;filas que faltan

		BITMAP_NEXT_ROW:
			MOV AX,BITMAP_X              ;AX = X del dibujo
			MOV SQUARE_X,AX              ;empezar en la primera columna
			MOV DI,0                     ;DI = columna

		BITMAP_NEXT_COLUMN:
			MOV AL,[SI]                  ;leer un caracter del dibujo
			CMP AL,'.'                   ;es un punto?
			JE BITMAP_EMPTY_SQUARE       ;si: dejarlo vacio
			PUSH BX                      ;guardar el color de BL
			CMP AL,'X'                   ;es una X?
			JE BITMAP_PAINT_SQUARE       ;si: se pinta con el color de BL
			CMP BITMAP_SOLID,01h         ;todo de un solo color?
			JE BITMAP_PAINT_SQUARE       ;si: tambien con el color de BL
			SUB AL,'0'                   ;no, es un numero: '0' a '3' -> color 0 a 3 (el codigo ASCII de '0' es 30h)
			MOV BL,AL                    ;ese es el color
			BITMAP_PAINT_SQUARE:
			OR BL,BITMAP_XOR             ;si BITMAP_XOR = 80h, el color lleva el bit de XOR
			CALL DRAW_SQUARE             ;pintar el cuadrito
			POP BX                       ;recuperar el color de BL

		BITMAP_EMPTY_SQUARE:
			INC SI                       ;siguiente caracter del dibujo
			MOV AX,SQUARE_WIDTH          ;AX = ancho del cuadrito
			ADD SQUARE_X,AX              ;moverse un cuadrito a la derecha
			INC DI                       ;DI + 1
			CMP DI,BITMAP_WIDTH          ;ya hice toda la fila?
			JL BITMAP_NEXT_COLUMN        ;no: siguiente cuadrito

			MOV AX,SQUARE_HEIGHT         ;AX = alto del cuadrito
			ADD SQUARE_Y,AX              ;bajar un cuadrito
			DEC BITMAP_ROWS_LEFT         ;una fila menos
			JNZ BITMAP_NEXT_ROW          ;quedan filas: seguir

		RET                              ;volver a quien lo llamo
	DRAW_BITMAP ENDP

	DRAW_BIG_TEXT PROC NEAR              ;escribir con letras grandes: SI = texto, esquina en (BITMAP_X, BITMAP_Y), BL = color

;       La BIOS guarda el dibujo de cada letra (8 x 8 puntos) en la memoria F000:FA6E.
;       Cada letra ocupa 8 bytes (uno por fila) y cada bit en 1 es un punto de la letra.
;       Ejemplo: la 'A' (41h = 65) empieza en FA6E + 65 * 8. Su primera fila es 30h = 00110000b -> ..XX....
;       Aqui cada punto se pinta como un cuadrito (de 3 x 3 en GAME OVER), asi la letra mide 24 x 24 pixeles.
		MOV AX,0F000h                    ;AX = 0F000h
		MOV ES,AX                        ;ES = segmento de la BIOS (DS sigue apuntando a nuestros datos)

		BIG_TEXT_NEXT_LETTER:
			MOV AL,[SI]                  ;leer una letra del texto
			CMP AL,'$'                   ;se acabo el texto?
			JE BIG_TEXT_DONE             ;si: salir

			MOV AH,00h                   ;AX = codigo ASCII de la letra
			MOV DI,AX                    ;DI = AX
			MOV CL,03h                   ;CL = 3
			SHL DI,CL                    ;DI = letra * 8 (SHL 3 = multiplicar por 8)
			ADD DI,0FA6Eh                ;DI = donde empieza el dibujo de esta letra

			MOV AX,BITMAP_Y              ;AX = Y del dibujo
			MOV SQUARE_Y,AX              ;empezar en la primera fila
			MOV BIG_ROWS_LEFT,08h        ;8 filas

		BIG_TEXT_NEXT_ROW:
			MOV AL,ES:[DI]               ;leer la fila de la letra (8 bits = 8 puntos)
			MOV BIG_ROW_BITS,AL          ;puntos de la fila = AL
			MOV AX,BITMAP_X              ;AX = X del dibujo
			MOV SQUARE_X,AX              ;empezar en la primera columna
			MOV BIG_COLS_LEFT,08h        ;8 puntos

		BIG_TEXT_NEXT_DOT:
			SHL BIG_ROW_BITS,1           ;el bit de la izquierda sale al CARRY (CF)
			JNC BIG_TEXT_NO_DOT          ;CF = 0: no hay punto aqui
			CALL DRAW_SQUARE             ;CF = 1: pintar el cuadrito

		BIG_TEXT_NO_DOT:
			MOV AX,SQUARE_WIDTH          ;AX = ancho del cuadrito
			ADD SQUARE_X,AX              ;moverse un cuadrito a la derecha
			DEC BIG_COLS_LEFT            ;puntos que faltan - 1
			JNZ BIG_TEXT_NEXT_DOT        ;quedan puntos en esta fila

			MOV AX,SQUARE_HEIGHT         ;AX = alto del cuadrito
			ADD SQUARE_Y,AX              ;bajar un cuadrito
			INC DI                       ;siguiente fila de la letra
			DEC BIG_ROWS_LEFT            ;filas de la letra que faltan - 1
			JNZ BIG_TEXT_NEXT_ROW        ;quedan filas

;           Siguiente letra: 8 cuadritos a la derecha (8 x 3 = 24 pixeles)
			MOV AX,SQUARE_WIDTH          ;AX = ancho del cuadrito
			MOV CL,03h                   ;CL = 3
			SHL AX,CL                    ;AX = SQUARE_WIDTH * 8
			ADD BITMAP_X,AX              ;X del dibujo + AX
			INC SI                       ;siguiente letra del texto
			JMP BIG_TEXT_NEXT_LETTER     ;saltar a BIG_TEXT_NEXT_LETTER

		BIG_TEXT_DONE:
			RET                          ;volver a quien lo llamo
	DRAW_BIG_TEXT ENDP

	SHOW_LEVEL_JOKE PROC NEAR            ;pantalla entre niveles: 'LEVEL: n' grande, un componente pixeleado y su chiste

		CALL SPEAKER_OFF                 ;que no siga sonando (aqui el juego se queda esperando)
		CALL CLEAR_SCREEN                ;borrar la pantalla
		CALL DRAW_GAME_STARS              ;estrellitas de fondo
		CALL START_LEVEL_MUSIC            ;ya empieza la cancion del nivel que viene

;       'LEVEL: n' con letras grandes en magenta: 8 letras x 24 = 192 pixeles -> X = (320 - 192) / 2 = 64
		CALL UPDATE_LEVEL_TEXT           ;poner el numero del nivel nuevo en TEXT_LEVEL
		MOV SQUARE_WIDTH,03h             ;cada punto de la letra = cuadrito de 3 x 3
		MOV SQUARE_HEIGHT,03h            ;alto del cuadrito = 3
		MOV BITMAP_X,40h                 ;X = 64
		MOV BITMAP_Y,0Ch                 ;Y = 12
		LEA SI,TEXT_LEVEL                ;'LEVEL: 2'
		MOV BL,02h                       ;color 2 = magenta
		CALL DRAW_BIG_TEXT               ;escribir con letras grandes

		CMP CURRENT_LEVEL,05h            ;antes del nivel 5: presentacion del jefe
		JNE NOT_BOSS_INTRO               ;si no son iguales: saltar a NOT_BOSS_INTRO
		JMP BOSS_INTRO                   ;saltar a BOSS_INTRO
		NOT_BOSS_INTRO:

;       Elegir el dibujo y el chiste segun el nivel que empieza
		MOV BL,03h                       ;color para las X (los dibujos usan numeros de color, pero por si acaso)
		CMP CURRENT_LEVEL,02h            ;comparar nivel actual con 2
		JE JOKE_LED                      ;antes del nivel 2: LED
		CMP CURRENT_LEVEL,03h            ;comparar nivel actual con 3
		JE JOKE_CAPACITOR                ;antes del nivel 3: capacitor

;       Antes del nivel 4: resistencia (25 x 7 cuadritos de 6 x 6 = 150 x 42 -> X = (320 - 150) / 2 = 85)
		LEA SI,RESISTOR_PICTURE          ;SI = direccion del dibujo de la resistencia
		MOV BITMAP_WIDTH,19h             ;25 cuadritos de ancho
		MOV BITMAP_HEIGHT,07h            ;7 cuadritos de alto
		MOV SQUARE_WIDTH,06h             ;ancho del cuadrito = 6
		MOV SQUARE_HEIGHT,06h            ;alto del cuadrito = 6
		MOV BITMAP_X,55h                 ;X = 85
		MOV BITMAP_Y,3Fh                 ;Y = 63
		CALL DRAW_BITMAP                 ;dibujar el dibujo
		LEA SI,TEXT_JOKE_RESISTOR        ;"It's not personal... I just resist." (35 letras)
		MOV DL,02h                       ;columna 2 -> centrado
		JMP SHOW_JOKE_TEXT               ;saltar a SHOW_JOKE_TEXT

;       LED (17 x 20 cuadritos de 5 x 4 = 85 x 80 -> X = (320 - 85) / 2 = 117)
		JOKE_LED:
		LEA SI,LED_PICTURE               ;SI = direccion del dibujo del LED
		MOV BITMAP_WIDTH,11h             ;17 cuadritos de ancho
		MOV BITMAP_HEIGHT,14h            ;20 cuadritos de alto
		MOV SQUARE_WIDTH,05h             ;ancho del cuadrito = 5
		MOV SQUARE_HEIGHT,04h            ;alto del cuadrito = 4
		MOV BITMAP_X,75h                 ;X = 117
		MOV BITMAP_Y,2Ch                 ;Y = 44
		CALL DRAW_BITMAP                 ;dibujar el dibujo
		LEA SI,TEXT_JOKE_LED             ;"They only notice me when I'm on." (32 letras)
		MOV DL,04h                       ;columna 4 -> centrado
		JMP SHOW_JOKE_TEXT               ;saltar a SHOW_JOKE_TEXT

;       Capacitor (13 x 20 cuadritos de 5 x 4 = 65 x 80 -> X = (320 - 65) / 2 = 127)
		JOKE_CAPACITOR:
		LEA SI,CAPACITOR_PICTURE         ;SI = direccion del dibujo del capacitor
		MOV BITMAP_WIDTH,0Dh             ;13 cuadritos de ancho
		MOV BITMAP_HEIGHT,14h            ;20 cuadritos de alto
		MOV SQUARE_WIDTH,05h             ;ancho del cuadrito = 5
		MOV SQUARE_HEIGHT,04h            ;alto del cuadrito = 4
		MOV BITMAP_X,7Fh                 ;X = 127
		MOV BITMAP_Y,2Ch                 ;Y = 44
		CALL DRAW_BITMAP                 ;dibujar el dibujo
		LEA SI,TEXT_JOKE_CAPACITOR       ;"Connect me backwards and you'll see." (36 letras)
		MOV DL,02h                       ;columna 2 -> centrado
		JMP SHOW_JOKE_TEXT               ;saltar a SHOW_JOKE_TEXT

;       Antes del nivel 5: el jefe (el mismo chip del juego), su nombre y una frase
		BOSS_INTRO:
		MOV CHIP_Y,28h                   ;aqui el chip va un poco mas abajo (Y = 40)
		CALL CLEAR_CHIP_AREA             ;negro detras del chip
		CALL DRAW_BOSS                   ;dibujar el chip
		MOV CHIP_Y,21h                   ;en el nivel va en Y = 33
		MOV DH,0Ch                       ;fila 12
		MOV DL,0Fh                       ;columna 15
		LEA SI,TEXT_BOSS_TITLE           ;'FINAL BOSS'
		MOV BL,02h                       ;magenta
		CALL PRINT_TEXT_COLOR            ;escribir el texto de color
		MOV DH,0Eh                       ;fila 14
		MOV DL,09h                       ;columna 9
		LEA SI,TEXT_BOSS_NAME            ;'THE INTEGRATED CIRCUIT'
		CALL PRINT_TEXT                  ;escribir el texto
		LEA SI,TEXT_BOSS_QUOTE           ;'I have 24 pins and 0 mercy.' (27 letras)
		MOV DL,06h                       ;columna 6

;       El chiste en cian, debajo del dibujo (DL ya tiene la columna, SI el texto)
		SHOW_JOKE_TEXT:
		MOV DH,11h                       ;fila 17
		MOV BL,01h                       ;color 1 = cian
		CALL PRINT_TEXT_COLOR            ;escribir el texto de color

		MOV DH,15h                       ;fila 21
		MOV DL,0Eh                       ;columna 14
		LEA SI,TEXT_PRESS_SPACE          ;'PRESS SPACE'
		CALL PRINT_TEXT                  ;escribir el texto

;       Vaciar las teclas guardadas y esperar ESPACIO (la musica sigue sonando)
		CALL WAIT_FOR_SPACE_KEY          ;esperar ESPACIO

		RET                              ;volver a quien lo llamo
	SHOW_LEVEL_JOKE ENDP

	PLAY_SOUND PROC NEAR                 ;efecto de sonido: AX = divisor del tono, CL = duracion en cuadros
		MOV SOUND_TIMER,CL               ;cuantos cuadros va a sonar (mientras tanto la musica espera)
		CALL SET_SPEAKER_TONE            ;programar el timer 8253 y prender el parlante
		RET                              ;volver a quien lo llamo
	PLAY_SOUND ENDP

	SPEAKER_OFF PROC NEAR                ;apagar el parlante

		IN AL,61h                        ;leer como esta el puerto 61h
		AND AL,0FCh                      ;apagar los bits 0 y 1 (FCh = 11111100b)
		OUT 61h,AL                       ;el parlante se calla
		MOV SOUND_TIMER,00h              ;tiempo del sonido = 0
		MOV SPEAKER_DIVISOR,0000h        ;ya no suena nada

		RET                              ;volver a quien lo llamo
	SPEAKER_OFF ENDP

	UPDATE_SOUND PROC NEAR               ;una vez por cuadro: apaga el sonido cuando se acaba su tiempo

		CMP SOUND_TIMER,00h              ;esta sonando algo?
		JE SOUND_DONE                    ;no: nada que hacer
		DEC SOUND_TIMER                  ;un cuadro menos
		JNZ SOUND_DONE                   ;todavia le queda tiempo
		CALL SPEAKER_OFF                 ;se acabo el tiempo: apagar

		SOUND_DONE:
			RET                          ;volver a quien lo llamo
	UPDATE_SOUND ENDP

	SOUND_WALL PROC NEAR                 ;sonido: la pelota rebota en una pared o en el techo
		MOV AX,TONE_WALL                 ;AX = tono de pared
		MOV CL,01h                       ;1 cuadro (corto)
		CALL PLAY_SOUND                  ;hacer sonar el efecto
		RET                              ;volver a quien lo llamo
	SOUND_WALL ENDP

	SOUND_PADDLE PROC NEAR               ;sonido: la pelota rebota en la paleta
		MOV AX,TONE_PADDLE               ;AX = tono de paleta
		MOV CL,02h                       ;2 cuadros
		CALL PLAY_SOUND                  ;hacer sonar el efecto
		RET                              ;volver a quien lo llamo
	SOUND_PADDLE ENDP

	SOUND_BRICK PROC NEAR                ;sonido: se rompe un bloque
		MOV AX,TONE_BRICK                ;AX = tono de bloque
		MOV CL,02h                       ;2 cuadros
		CALL PLAY_SOUND                  ;hacer sonar el efecto
		RET                              ;volver a quien lo llamo
	SOUND_BRICK ENDP

	SOUND_LIFE_LOST PROC NEAR            ;sonido: se pierde una vida
		MOV AX,TONE_LIFE_LOST            ;AX = tono de vida perdida
		MOV CL,06h                       ;6 cuadros (largo)
		CALL PLAY_SOUND                  ;hacer sonar el efecto
		RET                              ;volver a quien lo llamo
	SOUND_LIFE_LOST ENDP

	SOUND_POWER_UP PROC NEAR             ;sonido: vida extra o nivel terminado
		MOV AX,TONE_POWER_UP             ;AX = tono de premio
		MOV CL,04h                       ;4 cuadros
		CALL PLAY_SOUND                  ;hacer sonar el efecto
		RET                              ;volver a quien lo llamo
	SOUND_POWER_UP ENDP

	LOSE_LIFE PROC NEAR                  ;la pelota cayo: perder una vida

		DEC LIVES                        ;una vida menos
		CALL DRAW_LIVES_HEARTS           ;un corazon menos arriba
		CALL SOUND_LIFE_LOST             ;sonido de vida perdida
		MOV BALL_SPIKY,00h               ;se pierden las espinas
		MOV HAS_GUN,00h                  ;se pierden las balas
		CALL CLEAR_BOLTS                 ;se borran los rayos del jefe (para empezar tranquilo)

		CMP LIVES,00h                    ;quedan vidas?
		JE NO_LIVES_LEFT                 ;no: se acabo el juego
		CALL RESET_BALL_POSITION         ;si: la pelota vuelve a empezar
		RET                              ;volver a quien lo llamo

		NO_LIVES_LEFT:
			MOV GAME_WON,00h             ;perdio
			MOV GAME_ACTIVE,00h          ;se acaba el juego -> pantalla de game over
			RET                          ;volver a quien lo llamo
	LOSE_LIFE ENDP

	TRY_DROP_CAPSULE PROC NEAR           ;despues de romper un bloque: ver si cae una capsula desde (BRICK_X, BRICK_Y)
	                                     ;espada: al romper el 4to bloque del nivel; vida extra: cuando quedan 3 bloques (no en el nivel 1)
		CMP CAPSULE_ACTIVE,01h           ;ya hay una capsula cayendo?
		JNE CAPSULE_CAN_DROP             ;no: se puede soltar una
		RET                              ;si: no soltar otra (se intenta con el siguiente bloque)
		CAPSULE_CAN_DROP:

;       La espada
		CMP SWORD_DROPPED,01h            ;ya cayo la espada en este nivel?
		JE TRY_LIFE_CAPSULE              ;si: ver la vida extra
		CMP SWORD_COUNTDOWN,00h          ;ya se rompieron los 4 bloques?
		JE DROP_SWORD                    ;si: soltar la espada
		DEC SWORD_COUNTDOWN              ;un bloque menos
		JNZ TRY_LIFE_CAPSULE             ;todavia faltan

		DROP_SWORD:
		MOV SWORD_DROPPED,01h            ;anotar que ya cayo
		MOV CAPSULE_TYPE,02h             ;tipo 2 = espada
		MOV CAPSULE_WIDTH,08h            ;9 pixeles (8 -> se cuentan 9)
		MOV CAPSULE_HEIGHT,0Dh           ;14 pixeles
		MOV AX,BRICK_X                   ;AX = X del bloque
		ADD AX,08h                       ;centrada en el bloque: (26 - 9) / 2 = 8
		JMP RELEASE_CAPSULE              ;saltar a RELEASE_CAPSULE

;       La vida extra
		TRY_LIFE_CAPSULE:
		CMP CURRENT_LEVEL,01h            ;en el nivel 1 no hay vida extra
		JE NO_CAPSULE_DROP               ;si son iguales: saltar a NO_CAPSULE_DROP
		CMP LIFE_CAPSULE_DROPPED,01h     ;ya cayo la vida extra en este nivel?
		JE NO_CAPSULE_DROP               ;si: solo cae una por nivel
		CMP BRICKS_LEFT,03h              ;quedan 3 bloques o menos?
		JG NO_CAPSULE_DROP               ;no (quedan mas): todavia no

		MOV LIFE_CAPSULE_DROPPED,01h     ;anotar que ya cayo
		MOV CAPSULE_TYPE,01h             ;tipo 1 = vida extra
		MOV CAPSULE_WIDTH,08h            ;corazon: 9 pixeles
		MOV CAPSULE_HEIGHT,07h           ;8 pixeles
		MOV AX,BRICK_X                   ;AX = X del bloque
		ADD AX,08h                       ;centrado en el bloque: (26 - 9) / 2 = 8

		RELEASE_CAPSULE:
		MOV CAPSULE_X,AX                 ;X de la capsula = AX
		MOV AX,BRICK_Y                   ;AX = Y del bloque
		MOV CAPSULE_Y,AX                 ;empieza a la altura del bloque roto
		MOV CAPSULE_ACTIVE,01h           ;empieza a caer

		NO_CAPSULE_DROP:
			RET                          ;volver a quien lo llamo
	TRY_DROP_CAPSULE ENDP

	MOVE_CAPSULE PROC NEAR               ;la capsula baja; si la paleta la atrapa, da su premio (vida extra, espinas o balas)

		CMP CAPSULE_ACTIVE,01h           ;hay una capsula cayendo?
		JE CAPSULE_IS_FALLING            ;si
		RET                              ;no: nada que hacer

		CAPSULE_IS_FALLING:
		MOV AX,CAPSULE_SPEED             ;AX = velocidad de la capsula
		ADD CAPSULE_Y,AX                 ;la capsula baja

;       La atrapo la paleta? (choque de rectangulos, igual que con la pelota)
		MOV AX,CAPSULE_X                 ;AX = X de la capsula
		ADD AX,CAPSULE_WIDTH             ;AX = AX + ancho de la capsula
		CMP AX,PADDLE_X                  ;comparar AX con X de la paleta
		JNG CAPSULE_NOT_CAUGHT           ;la capsula esta a la izquierda de la paleta
		MOV AX,PADDLE_X                  ;AX = X de la paleta
		ADD AX,PADDLE_WIDTH              ;AX = AX + ancho de la paleta
		CMP CAPSULE_X,AX                 ;comparar X de la capsula con AX
		JNL CAPSULE_NOT_CAUGHT           ;la capsula esta a la derecha de la paleta
		MOV AX,CAPSULE_Y                 ;AX = Y de la capsula
		ADD AX,CAPSULE_HEIGHT            ;AX = AX + alto de la capsula
		CMP AX,PADDLE_Y                  ;comparar AX con Y de la paleta
		JNG CAPSULE_NOT_CAUGHT           ;la capsula esta arriba de la paleta
		MOV AX,PADDLE_Y                  ;AX = Y de la paleta
		ADD AX,PADDLE_HEIGHT             ;AX = AX + alto de la paleta
		CMP CAPSULE_Y,AX                 ;comparar Y de la capsula con AX
		JNL CAPSULE_NOT_CAUGHT           ;la capsula esta abajo de la paleta

		MOV CAPSULE_ACTIVE,00h           ;atrapada: desaparece
		CMP CAPSULE_TYPE,02h             ;era la espada?
		JE CAUGHT_SWORD                  ;si
		CMP CAPSULE_TYPE,03h             ;eran las balas?
		JE CAUGHT_GUN                    ;si
		CALL GIVE_EXTRA_LIFE             ;no: era la vida extra
		RET                              ;volver a quien lo llamo
		CAUGHT_SWORD:
		CALL GIVE_SPIKES                 ;la pelota se llena de espinas
		RET                              ;volver a quien lo llamo
		CAUGHT_GUN:
		CALL GIVE_GUN                    ;la paleta tiene caniones
		RET                              ;volver a quien lo llamo

		CAPSULE_NOT_CAUGHT:
			MOV AX,WINDOW_HEIGHT         ;llego abajo sin que la atrapen?
			SUB AX,CAPSULE_HEIGHT        ;AX = AX - alto de la capsula
			SUB AX,WINDOW_BOUNDS         ;AX = AX - margen de los bordes
			CMP CAPSULE_Y,AX             ;comparar Y de la capsula con AX
			JNG MOVE_CAPSULE_DONE        ;no: sigue cayendo
			MOV CAPSULE_ACTIVE,00h       ;si: se perdio

		MOVE_CAPSULE_DONE:
			RET                          ;volver a quien lo llamo
	MOVE_CAPSULE ENDP

	DRAW_CAPSULE PROC NEAR               ;dibujar la capsula que cae (corazon, espada o bala) en modo XOR: dibujarla 2 veces la borra

		CMP CAPSULE_ACTIVE,01h           ;hay una capsula?
		JNE DRAW_CAPSULE_DONE            ;no: nada que dibujar

		MOV AX,CAPSULE_X                 ;AX = X de la capsula
		MOV BITMAP_X,AX                  ;el dibujo va donde esta la capsula
		MOV AX,CAPSULE_Y                 ;AX = Y de la capsula
		MOV BITMAP_Y,AX                  ;Y del dibujo = AX
		MOV SQUARE_WIDTH,01h             ;cuadritos de 1 x 1 (pixeles)
		MOV SQUARE_HEIGHT,01h            ;alto del cuadrito = 1

		CMP CAPSULE_TYPE,02h             ;es la espada?
		JE DRAW_SWORD_CAPSULE            ;si
		CMP CAPSULE_TYPE,03h             ;son las balas?
		JE DRAW_GUN_CAPSULE              ;si

;       Corazon (vida extra): 9 x 8 cuadritos
		LEA SI,HEART_PICTURE             ;SI = direccion del dibujo del corazon
		MOV BITMAP_WIDTH,09h             ;ancho del dibujo = 9
		MOV BITMAP_HEIGHT,08h            ;alto del dibujo = 8
		JMP DRAW_CAPSULE_PICTURE         ;saltar a DRAW_CAPSULE_PICTURE

;       Espada (espinas): 9 x 14 cuadritos
		DRAW_SWORD_CAPSULE:
		LEA SI,SWORD_PICTURE             ;SI = direccion del dibujo de la espada
		MOV BITMAP_WIDTH,09h             ;ancho del dibujo = 9
		MOV BITMAP_HEIGHT,0Eh            ;alto del dibujo = 14
		JMP DRAW_CAPSULE_PICTURE         ;saltar a DRAW_CAPSULE_PICTURE

;       Balas: 5 x 9 pixeles
		DRAW_GUN_CAPSULE:
		LEA SI,BULLET_PICTURE            ;SI = direccion del dibujo de la bala
		MOV BITMAP_WIDTH,05h             ;ancho del dibujo = 5
		MOV BITMAP_HEIGHT,09h            ;alto del dibujo = 9

		DRAW_CAPSULE_PICTURE:
		MOV BITMAP_XOR,80h               ;modo XOR: dibujarla otra vez la borra
		CALL DRAW_BITMAP                 ;dibujar el dibujo
		MOV BITMAP_XOR,00h               ;los demas dibujos van normales

		DRAW_CAPSULE_DONE:
			RET                          ;volver a quien lo llamo
	DRAW_CAPSULE ENDP

	GIVE_EXTRA_LIFE PROC NEAR            ;se atrapo la capsula: una vida mas

		INC LIVES                        ;una vida mas (maximo se llega a 7: 3 + 1 por cada nivel)
		CALL DRAW_LIVES_HEARTS           ;un corazon mas arriba
		CALL SOUND_POWER_UP              ;sonido agudo
		RET                              ;volver a quien lo llamo
	GIVE_EXTRA_LIFE ENDP

	GIVE_SPIKES PROC NEAR                ;se atrapo la espada: la pelota se llena de espinas
		MOV BALL_SPIKY,01h               ;pelota con espinas = 1
		CALL SOUND_POWER_UP              ;sonido agudo
		RET                              ;volver a quien lo llamo
	GIVE_SPIKES ENDP


;   =====================================================================
;   PASO 17: menu nuevo, pausa, corazones de vidas, balas y jefe final
;   =====================================================================

	DRAW_RECT_LIST PROC NEAR             ;dibujar varios rectangulos: SI = lista (cantidad, y luego X, Y, ancho, alto, color), mas RECT_ORIGIN_X/Y

		MOV CX,[SI]                      ;cuantos rectangulos hay
		ADD SI,02h                       ;el primero empieza despues de la cantidad

		NEXT_RECT_IN_LIST:
			PUSH CX                      ;DRAW_SQUARE usa CX: guardarlo
			MOV AX,[SI]                  ;AX = el dato al que apunta SI
			ADD AX,RECT_ORIGIN_X        ;(normalmente 0)
			MOV SQUARE_X,AX              ;X
			MOV AX,[SI+2]                ;AX = el dato en SI + 2
			ADD AX,RECT_ORIGIN_Y         ;AX = AX + Y de origen
			MOV SQUARE_Y,AX              ;Y
			MOV AX,[SI+4]                ;AX = el dato en SI + 4
			MOV SQUARE_WIDTH,AX          ;ancho
			MOV AX,[SI+6]                ;AX = el dato en SI + 6
			MOV SQUARE_HEIGHT,AX         ;alto
			MOV BL,[SI+8]                ;color (es un DW, se usa el byte bajo)
			CALL DRAW_SQUARE             ;pintar el cuadrito
			ADD SI,0Ah                   ;siguiente rectangulo (5 numeros x 2 bytes = 10)
			POP CX                       ;recuperar CX de la pila
			LOOP NEXT_RECT_IN_LIST       ;LOOP = DEC CX y saltar si CX no es 0

		RET                              ;volver a quien lo llamo
	DRAW_RECT_LIST ENDP

	NEXT_RANDOM PROC NEAR                ;numero "al azar" en AX: RANDOM_SEED = RANDOM_SEED * 25173 + 13849
		MOV AX,RANDOM_SEED               ;AX = semilla al azar
		MOV BX,6255h                     ;25173
		MUL BX                           ;DX:AX = AX * BX (solo se usa AX, la parte baja)
		ADD AX,3619h                     ;+ 13849
		MOV RANDOM_SEED,AX               ;semilla al azar = AX
		RET                              ;volver a quien lo llamo
	NEXT_RANDOM ENDP

	DRAW_KEYCAP PROC NEAR                ;dibujar una tecla: DH = fila, DL = columna, SI = texto, KEYCAP_CHARS = letras

		PUSH DX                          ;DRAW_SQUARE cambia DX: guardar la fila y la columna

;       Esquina de la tecla: un pixel antes de la letra (columna x 8 - 1, fila x 8 - 1)
		MOV AL,DL                        ;AL = DL
		MOV AH,00h                       ;AH = 0
		MOV CL,03h                       ;CL = 3
		SHL AX,CL                        ;AX = columna x 8
		DEC AX                           ;AX - 1
		MOV SQUARE_X,AX                  ;X del cuadrito = AX
		MOV AL,DH                        ;AL = DH
		MOV AH,00h                       ;AH = 0
		SHL AX,CL                        ;AX = fila x 8
		DEC AX                           ;AX - 1
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV AX,KEYCAP_CHARS              ;AX = letras de la tecla
		SHL AX,CL                        ;letras x 8
		ADD AX,02h                       ;AX = AX + 2
		MOV SQUARE_WIDTH,AX              ;ancho = letras x 8 + 2
		MOV SQUARE_HEIGHT,0Ah            ;alto = 10

;       Sombra magenta (1 pixel abajo y a la derecha) y la tecla gris encima
		INC SQUARE_X                     ;X del cuadrito + 1
		INC SQUARE_Y                     ;Y del cuadrito + 1
		MOV BL,02h                       ;BL = 2
		CALL DRAW_SQUARE                 ;pintar el cuadrito
		DEC SQUARE_X                     ;X del cuadrito - 1
		DEC SQUARE_Y                     ;Y del cuadrito - 1
		MOV BL,03h                       ;BL = 3
		CALL DRAW_SQUARE                 ;pintar el cuadrito

;       La letra en negro: XOR con 3 sobre el gris (3 XOR 3 = 0 = negro)
		POP DX                           ;recuperar la fila y la columna
		MOV BL,83h                       ;BL = 83h
		CALL PRINT_TEXT_COLOR            ;escribir el texto de color
		RET                              ;volver a quien lo llamo
	DRAW_KEYCAP ENDP

	DRAW_MENU_OPTIONS PROC NEAR          ;las dos opciones de la caja; la elegida lleva barra cian y un puntito

;       Borrar el interior de la caja
		MOV SQUARE_X,57h                 ;87
		MOV SQUARE_Y,57h                 ;87
		MOV SQUARE_WIDTH,92h             ;146
		MOV SQUARE_HEIGHT,1Eh            ;30
		MOV BL,00h                       ;BL = 0
		CALL DRAW_SQUARE                 ;pintar el cuadrito

;       Barra cian y puntito en la opcion elegida
		MOV SQUARE_Y,57h                 ;START: Y = 87
		CMP MENU_OPTION,00h              ;comparar opcion del menu con 0
		JE MENU_BAR_Y_OK                 ;si son iguales: saltar a MENU_BAR_Y_OK
		MOV SQUARE_Y,67h                 ;EXIT: Y = 103
		MENU_BAR_Y_OK:
		MOV SQUARE_X,65h                 ;X = 101
		MOV SQUARE_WIDTH,73h             ;115
		MOV SQUARE_HEIGHT,0Ah            ;10
		MOV BL,01h                       ;cian
		CALL DRAW_SQUARE                 ;pintar el cuadrito
		MOV SQUARE_X,5Ch                 ;puntito en X = 92
		ADD SQUARE_Y,03h                 ;Y del cuadrito + 3
		MOV SQUARE_WIDTH,03h             ;ancho del cuadrito = 3
		MOV SQUARE_HEIGHT,03h            ;alto del cuadrito = 3
		MOV BL,03h                       ;BL = 3
		CALL DRAW_SQUARE                 ;pintar el cuadrito

;       START GAME (fila 11)
		MOV KEYCAP_CHARS,01h             ;letras de la tecla = 1
		MOV DH,0Bh                       ;fila 11
		MOV DL,0Dh                       ;columna 13
		LEA SI,TEXT_KEY_S                ;SI = direccion del texto 'S'
		CALL DRAW_KEYCAP                 ;dibujar la tecla
		MOV DH,0Bh                       ;DH = 11
		MOV DL,0Fh                       ;DL = 15
		LEA SI,TEXT_MENU_START           ;SI = direccion del texto 'START GAME'
		MOV BL,03h                       ;no elegida: gris
		CMP MENU_OPTION,00h              ;comparar opcion del menu con 0
		JNE PRINT_START_OPTION           ;si no son iguales: saltar a PRINT_START_OPTION
		MOV BL,81h                       ;elegida: XOR 1 sobre la barra cian = letras negras
		PRINT_START_OPTION:
		CALL PRINT_TEXT_COLOR            ;escribir el texto de color

;       EXIT GAME (fila 13)
		MOV DH,0Dh                       ;fila 13
		MOV DL,0Dh                       ;columna 13
		LEA SI,TEXT_KEY_E                ;SI = direccion del texto 'E'
		CALL DRAW_KEYCAP                 ;dibujar la tecla
		MOV DH,0Dh                       ;DH = 13
		MOV DL,0Fh                       ;DL = 15
		LEA SI,TEXT_MENU_EXIT            ;SI = direccion del texto 'EXIT GAME'
		MOV BL,03h                       ;BL = 3
		CMP MENU_OPTION,01h              ;comparar opcion del menu con 1
		JNE PRINT_EXIT_OPTION            ;si no son iguales: saltar a PRINT_EXIT_OPTION
		MOV BL,81h                       ;BL = 81h
		PRINT_EXIT_OPTION:
		CALL PRINT_TEXT_COLOR            ;escribir el texto de color
		RET                              ;volver a quien lo llamo
	DRAW_MENU_OPTIONS ENDP

	DRAW_MENU_CONTROLS PROC NEAR         ;los controles con teclas dibujadas: [A][D] OR MOUSE > MOVE ...

;       Fila 16: [A] [D] OR MOUSE > MOVE
		MOV KEYCAP_CHARS,01h             ;letras de la tecla = 1
		MOV DH,10h                       ;fila 16
		MOV DL,08h                       ;columna 8
		LEA SI,TEXT_KEY_A                ;SI = direccion del texto 'A'
		CALL DRAW_KEYCAP                 ;dibujar la tecla
		MOV DH,10h                       ;fila 16
		MOV DL,0Ah                       ;columna 10
		LEA SI,TEXT_KEY_D                ;SI = direccion del texto 'D'
		CALL DRAW_KEYCAP                 ;dibujar la tecla
		MOV DH,10h                       ;fila 16
		LEA SI,TEXT_OR_MOUSE             ;SI = direccion del texto 'OR MOUSE'
		LEA DI,TEXT_MOVE                 ;DI = direccion del texto 'MOVE'
		CALL DRAW_CONTROL_WORDS          ;dibujar una fila de controles

;       Fila 18: [SPACE] OR CLICK > LAUNCH
		MOV KEYCAP_CHARS,05h             ;letras de la tecla = 5
		MOV DH,12h                       ;fila 18
		MOV DL,06h                       ;columna 6
		LEA SI,TEXT_KEY_SPACE            ;SI = direccion del texto 'SPACE'
		CALL DRAW_KEYCAP                 ;dibujar la tecla
		MOV DH,12h                       ;fila 18
		LEA SI,TEXT_OR_CLICK             ;SI = direccion del texto 'OR CLICK'
		LEA DI,TEXT_LAUNCH               ;DI = direccion del texto 'LAUNCH'
		CALL DRAW_CONTROL_WORDS          ;dibujar una fila de controles

;       Fila 20: [P] OR ESC > PAUSE
		MOV KEYCAP_CHARS,01h             ;letras de la tecla = 1
		MOV DH,14h                       ;fila 20
		MOV DL,0Ah                       ;columna 10
		LEA SI,TEXT_KEY_P                ;SI = direccion del texto 'P'
		CALL DRAW_KEYCAP                 ;dibujar la tecla
		MOV DH,14h                       ;fila 20
		LEA SI,TEXT_OR_ESC               ;SI = direccion del texto 'OR ESC'
		LEA DI,TEXT_PAUSE_WORD           ;DI = direccion del texto 'PAUSE'
		CALL DRAW_CONTROL_WORDS          ;dibujar una fila de controles
		RET                              ;volver a quien lo llamo
	DRAW_MENU_CONTROLS ENDP

	DRAW_CONTROL_WORDS PROC NEAR         ;en la fila DH: texto SI en cian (columna 12), flechita magenta (21) y texto DI en gris (23)
		PUSH DX                          ;guardar DX en la pila
		MOV DL,0Ch                       ;columna 12
		MOV BL,01h                       ;BL = 1
		CALL PRINT_TEXT_COLOR            ;'OR MOUSE'
		POP DX                           ;recuperar DX de la pila
		PUSH DX                          ;guardar DX en la pila
		MOV DL,15h                       ;columna 21
		LEA SI,TEXT_ARROW                ;SI = direccion de TEXT_ARROW
		MOV BL,02h                       ;BL = 2
		CALL PRINT_TEXT_COLOR            ;flechita
		POP DX                           ;recuperar DX de la pila
		MOV DL,17h                       ;columna 23
		MOV SI,DI                        ;SI = DI
		MOV BL,03h                       ;BL = 3
		CALL PRINT_TEXT_COLOR            ;'MOVE'
		RET                              ;volver a quien lo llamo
	DRAW_CONTROL_WORDS ENDP

	DRAW_FANCY_BRICK PROC NEAR           ;bloque con sombra magenta: los cian con brillo blanco, los grises con una rayita cian

		PUSH BX                          ;guardar el color
		INC BRICK_X                      ;sombra: 1 pixel a la derecha y abajo
		INC BRICK_Y                      ;Y del bloque + 1
		MOV BL,02h                       ;BL = 2
		CALL DRAW_ONE_BRICK              ;dibujar un bloque
		DEC BRICK_X                      ;X del bloque - 1
		DEC BRICK_Y                      ;Y del bloque - 1
		POP BX                           ;recuperar BX de la pila
		PUSH BX                          ;guardar BX en la pila
		CALL DRAW_ONE_BRICK              ;el bloque
		POP BX                           ;recuperar BX de la pila
		CMP BL,03h                       ;gris: lleva una rayita cian
		JE FANCY_GRAY_DASH               ;si son iguales: saltar a FANCY_GRAY_DASH
		CMP BL,01h                       ;cian: lleva brillo
		JNE FANCY_BRICK_DONE             ;si no son iguales: saltar a FANCY_BRICK_DONE

		MOV AX,BRICK_X                   ;AX = X del bloque
		MOV SQUARE_X,AX                  ;X del cuadrito = AX
		MOV AX,BRICK_Y                   ;AX = Y del bloque
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV AX,BRICK_WIDTH               ;AX = ancho del bloque
		INC AX                           ;AX + 1
		MOV SQUARE_WIDTH,AX              ;brillo de arriba: todo el ancho, 1 pixel de alto
		MOV SQUARE_HEIGHT,01h            ;alto del cuadrito = 1
		MOV BL,03h                       ;BL = 3
		CALL DRAW_SQUARE                 ;pintar el cuadrito
		MOV SQUARE_WIDTH,01h             ;brillo de la izquierda: 1 pixel de ancho, todo el alto
		MOV AX,BRICK_HEIGHT              ;AX = alto del bloque
		INC AX                           ;AX + 1
		MOV SQUARE_HEIGHT,AX             ;alto del cuadrito = AX
		CALL DRAW_SQUARE                 ;pintar el cuadrito

		RET                              ;volver a quien lo llamo

		FANCY_GRAY_DASH:
		CMP BRICK_WIDTH,0Fh              ;solo en los bloques del juego (los del menu son muy chiquitos)
		JL FANCY_BRICK_DONE              ;si es menor: saltar a FANCY_BRICK_DONE
		MOV AX,BRICK_X                   ;AX = X del bloque
		ADD AX,03h                       ;AX = AX + 3
		MOV SQUARE_X,AX                  ;X del cuadrito = AX
		MOV AX,BRICK_Y                   ;AX = Y del bloque
		ADD AX,02h                       ;AX = AX + 2
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV SQUARE_WIDTH,06h             ;rayita de 6 x 1
		MOV SQUARE_HEIGHT,01h            ;alto del cuadrito = 1
		MOV BL,01h                       ;BL = 1
		CALL DRAW_SQUARE                 ;pintar el cuadrito
		FANCY_BRICK_DONE:
			RET                          ;volver a quien lo llamo
	DRAW_FANCY_BRICK ENDP

	DRAW_HUD_LINE PROC NEAR              ;linea blanca debajo del puntaje (Y = 16), separa el puntaje de la zona de juego
		MOV SQUARE_X,0000h               ;X del cuadrito = 0
		MOV SQUARE_Y,0010h               ;Y del cuadrito = 16
		MOV SQUARE_WIDTH,0140h           ;320
		MOV SQUARE_HEIGHT,0001h          ;alto del cuadrito = 1
		MOV BL,03h                       ;BL = 3
		CALL DRAW_SQUARE                 ;pintar el cuadrito
		RET                              ;volver a quien lo llamo
	DRAW_HUD_LINE ENDP

	DRAW_LIVES_HEARTS PROC NEAR          ;un corazon por cada vida, arriba a la derecha (maximo 7)

;       Borrar donde van los corazones
		MOV SQUARE_X,0F8h                ;X = 248
		MOV SQUARE_Y,09h                 ;Y = 9
		MOV SQUARE_WIDTH,42h             ;66
		MOV SQUARE_HEIGHT,06h            ;6
		MOV BL,00h                       ;BL = 0
		CALL DRAW_SQUARE                 ;pintar el cuadrito

		MOV AL,LIVES                     ;AL = vidas
		CMP AL,07h                       ;mas de 7?
		JBE HEARTS_COUNT_OK              ;si es menor o igual (sin signo): saltar a HEARTS_COUNT_OK
		MOV AL,07h                       ;solo caben 7
		HEARTS_COUNT_OK:
		MOV HEARTS_TO_DRAW,AL            ;corazones que faltan = AL

		MOV BITMAP_X,0FAh                ;el primero en X = 250
		MOV BITMAP_Y,09h                 ;Y del dibujo = 9
		MOV BITMAP_WIDTH,07h             ;7 x 6 pixeles
		MOV BITMAP_HEIGHT,06h            ;alto del dibujo = 6
		MOV SQUARE_WIDTH,01h             ;ancho del cuadrito = 1
		MOV SQUARE_HEIGHT,01h            ;alto del cuadrito = 1

		NEXT_LIFE_HEART:
			CMP HEARTS_TO_DRAW,00h       ;ya estan todos?
			JE LIFE_HEARTS_DONE          ;si son iguales: saltar a LIFE_HEARTS_DONE
			LEA SI,HUD_HEART             ;SI = direccion del corazon chiquito
			CALL DRAW_BITMAP             ;dibujar el dibujo
			ADD BITMAP_X,09h             ;el siguiente 9 pixeles a la derecha
			DEC HEARTS_TO_DRAW           ;corazones que faltan - 1
			JMP NEXT_LIFE_HEART          ;saltar a NEXT_LIFE_HEART

		LIFE_HEARTS_DONE:
			RET                          ;volver a quien lo llamo
	DRAW_LIVES_HEARTS ENDP

	PAUSE_GAME PROC NEAR                 ;pausa: P o ESC. Dentro: P o ESC = seguir, Q = volver al menu, M = musica si/no

		CALL SPEAKER_OFF                 ;apagar el parlante
		MOV BL,02h                       ;mostrar la pelota y la paleta mientras esta en pausa
		CALL DRAW_BALL                   ;dibujar o borrar la pelota
		MOV BL,03h                       ;BL = 3
		CALL DRAW_PADDLE                 ;dibujar o borrar la paleta

;       'PAUSED' grande (6 letras x 16 = 96 pixeles -> X = (320 - 96) / 2 = 112)
		MOV SQUARE_WIDTH,02h             ;ancho del cuadrito = 2
		MOV SQUARE_HEIGHT,02h            ;alto del cuadrito = 2
		MOV BITMAP_X,70h                 ;X = 112
		MOV BITMAP_Y,76h                 ;Y = 118
		LEA SI,TEXT_PAUSED               ;SI = direccion del texto 'PAUSED'
		MOV BL,02h                       ;magenta
		CALL DRAW_BIG_TEXT               ;escribir con letras grandes
		MOV DH,11h                       ;fila 17
		MOV DL,05h                       ;columna 5
		LEA SI,TEXT_PAUSE_HELP           ;'P - CONTINUE    Q - MAIN MENU'
		CALL PRINT_TEXT                  ;escribir el texto
		MOV DH,13h                       ;fila 19
		MOV DL,0Ch                       ;columna 12
		LEA SI,TEXT_PAUSE_MUSIC          ;'M - MUSIC ON/OFF'
		CALL PRINT_TEXT                  ;escribir el texto

		PAUSE_WAIT_KEY:
			MOV AH,00h                   ;AH = 00h: sacar la tecla (AH = codigo, AL = letra)
			INT 16h                      ;esperar una tecla
			CMP AL,'p'                   ;comparar AL con 'p'
			JE PAUSE_CONTINUE            ;si son iguales: saltar a PAUSE_CONTINUE
			CMP AL,'P'                   ;comparar AL con 'P'
			JE PAUSE_CONTINUE            ;si son iguales: saltar a PAUSE_CONTINUE
			CMP AL,1Bh                   ;ESC
			JE PAUSE_CONTINUE            ;si son iguales: saltar a PAUSE_CONTINUE
			CMP AL,'q'                   ;comparar AL con 'q'
			JE PAUSE_TO_MENU             ;si son iguales: saltar a PAUSE_TO_MENU
			CMP AL,'Q'                   ;comparar AL con 'Q'
			JE PAUSE_TO_MENU             ;si son iguales: saltar a PAUSE_TO_MENU
			CMP AL,'m'                   ;comparar AL con 'm'
			JE PAUSE_MUSIC_KEY           ;si son iguales: saltar a PAUSE_MUSIC_KEY
			CMP AL,'M'                   ;comparar AL con 'M'
			JE PAUSE_MUSIC_KEY           ;si son iguales: saltar a PAUSE_MUSIC_KEY
			JMP PAUSE_WAIT_KEY           ;saltar a PAUSE_WAIT_KEY

		PAUSE_MUSIC_KEY:
			XOR MUSIC_ON,01h             ;prender o apagar la musica (suena al seguir jugando)
			JMP PAUSE_WAIT_KEY           ;saltar a PAUSE_WAIT_KEY

		PAUSE_CONTINUE:
			MOV BL,00h                   ;borrar la pelota y la paleta (el ciclo las vuelve a dibujar)
			CALL DRAW_BALL               ;dibujar o borrar la pelota
			CALL DRAW_PADDLE             ;dibujar o borrar la paleta
			MOV SQUARE_X,06h             ;borrar el letrero de la pausa
			MOV SQUARE_Y,74h             ;Y = 116
			MOV SQUARE_WIDTH,0134h       ;308
			MOV SQUARE_HEIGHT,2Eh        ;46 (hasta la fila 19)
			MOV BL,00h                   ;BL = 0
			CALL DRAW_SQUARE             ;pintar el cuadrito
			CALL REDRAW_BACKGROUND  ;las estrellas que estaban detras del letrero
			RET                          ;volver a quien lo llamo

		PAUSE_TO_MENU:
			MOV CURRENT_SCENE,00h        ;el ciclo principal muestra el menu
			RET                          ;volver a quien lo llamo
	PAUSE_GAME ENDP

	LAUNCH_OR_SHOOT PROC NEAR            ;ESPACIO o clic: lanzar la pelota, o disparar si ya esta en juego y hay balas
		CMP BALL_ON_PADDLE,01h           ;la pelota esta esperando?
		JNE TRY_TO_SHOOT                 ;no: ver si se puede disparar
		MOV BALL_ON_PADDLE,00h           ;si: la pelota sale
		RET                              ;volver a quien lo llamo
		TRY_TO_SHOOT:
		CMP HAS_GUN,01h                  ;tiene el poder de las balas?
		JNE LAUNCH_OR_SHOOT_DONE         ;si no son iguales: saltar a LAUNCH_OR_SHOOT_DONE
		CALL FIRE_BULLETS                ;disparar las balas
		LAUNCH_OR_SHOOT_DONE:
			RET                          ;volver a quien lo llamo
	LAUNCH_OR_SHOOT ENDP

	FIRE_BULLETS PROC NEAR               ;disparar dos balas, una de cada canion (solo si las anteriores ya desaparecieron)
		CMP BULLET_ACTIVE,00h            ;comparar bala volando con 0
		JNE FIRE_DONE                    ;si no son iguales: saltar a FIRE_DONE
		CMP [BULLET_ACTIVE+2],00h        ;comparar bala volando (+2) con 0
		JNE FIRE_DONE                    ;si no son iguales: saltar a FIRE_DONE

		MOV AX,PADDLE_Y                  ;AX = Y de la paleta
		SUB AX,05h                       ;salen justo encima de la paleta
		MOV BULLET_Y,AX                  ;Y de la bala = AX
		MOV [BULLET_Y+2],AX              ;Y de la bala (+2) = AX
		MOV AX,PADDLE_X                  ;AX = X de la paleta
		INC AX                           ;canion izquierdo
		MOV BULLET_X,AX                  ;X de la bala = AX
		MOV AX,PADDLE_X                  ;AX = X de la paleta
		ADD AX,PADDLE_WIDTH              ;AX = AX + ancho de la paleta
		DEC AX                           ;canion derecho
		DEC AX                           ;AX - 1
		MOV [BULLET_X+2],AX              ;X de la bala (+2) = AX
		MOV BULLET_ACTIVE,01h            ;bala volando = 1
		MOV [BULLET_ACTIVE+2],01h        ;bala volando (+2) = 1

		MOV AX,TONE_SHOOT                ;AX = tono de disparo
		MOV CL,02h                       ;CL = 2
		CALL PLAY_SOUND                  ;sonido de disparo
		FIRE_DONE:
			RET                          ;volver a quien lo llamo
	FIRE_BULLETS ENDP

	GIVE_GUN PROC NEAR                   ;se atrapo la capsula de las balas
		MOV HAS_GUN,01h                  ;tiene balas = 1
		CALL SOUND_POWER_UP              ;sonido de premio
		RET                              ;volver a quien lo llamo
	GIVE_GUN ENDP

	DRAW_BULLET PROC NEAR                ;dibujar la bala DI (DI = 0 o 2) de 2 x 4 pixeles con el color de BL
		MOV AX,BULLET_X[DI]              ;AX = X de la bala (numero DI)
		MOV SQUARE_X,AX                  ;X del cuadrito = AX
		MOV AX,BULLET_Y[DI]              ;AX = Y de la bala (numero DI)
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV SQUARE_WIDTH,02h             ;ancho del cuadrito = 2
		MOV SQUARE_HEIGHT,04h            ;alto del cuadrito = 4
		CALL DRAW_SQUARE                 ;pintar el cuadrito
		CMP BL,00h                       ;se estaba borrando?
		JNE DRAW_BULLET_DONE             ;si no son iguales: saltar a DRAW_BULLET_DONE
		CALL REDRAW_BACKGROUND      ;volver a pintar las estrellas que borro
		DRAW_BULLET_DONE:
		RET                              ;volver a quien lo llamo
	DRAW_BULLET ENDP

	UPDATE_BULLETS PROC NEAR             ;cada cuadro: borrar, mover, revisar choques y dibujar las 2 balas
		MOV DI,0                         ;DI = 0 (bala izquierda) o 2 (bala derecha)

		NEXT_BULLET:
			CMP BULLET_ACTIVE[DI],01h    ;esta volando?
			JNE BULLET_FINISHED          ;no: la siguiente

			MOV BL,00h                   ;BL = 0
			CALL DRAW_BULLET             ;borrarla
			MOV AX,BULLET_SPEED          ;AX = velocidad de la bala
			SUB BULLET_Y[DI],AX          ;subir

			MOV AX,CEILING_Y             ;AX = Y del techo
			CMP BULLET_Y[DI],AX          ;llego al techo?
			JL BULLET_STOP               ;si es menor: saltar a BULLET_STOP
			CALL BULLET_HITS_BOSS        ;choco con el jefe?
			CMP AL,01h                   ;comparar AL con 1
			JE BULLET_STOP               ;si son iguales: saltar a BULLET_STOP
			CALL BULLET_HITS_BRICK       ;choco con un bloque?
			CMP AL,01h                   ;comparar AL con 1
			JE BULLET_STOP               ;si son iguales: saltar a BULLET_STOP

			MOV BL,03h                   ;BL = 3
			CALL DRAW_BULLET             ;dibujarla (blanca) en su nueva posicion
			JMP BULLET_FINISHED          ;saltar a BULLET_FINISHED

			BULLET_STOP:
			MOV BULLET_ACTIVE[DI],00h    ;la bala desaparece

		BULLET_FINISHED:
			ADD DI,02h                   ;DI = DI + 2
			CMP DI,04h                   ;ya revise las 2?
			JL NEXT_BULLET               ;si es menor: saltar a NEXT_BULLET
		RET                              ;volver a quien lo llamo
	UPDATE_BULLETS ENDP

	BULLET_HITS_BRICK PROC NEAR          ;la bala DI esta sobre un bloque? AL = 1 si choco (los normales se rompen)

;       Columna = (X - BRICKS_START_X) / BRICK_STEP_X
		MOV AX,BULLET_X[DI]              ;AX = X de la bala (numero DI)
		SUB AX,BRICKS_START_X            ;AX = AX - X de la primera columna
		JL BULLET_NO_BRICK               ;a la izquierda de la rejilla
		MOV DX,0                         ;DX = 0
		DIV BRICK_STEP_X                 ;AX = columna, DX = resto (pixeles dentro de esa columna)
		CMP DX,BRICK_WIDTH               ;comparar DX con ancho del bloque
		JG BULLET_NO_BRICK               ;esta en el espacio entre dos bloques
		CMP AX,BRICK_COLUMNS             ;comparar AX con columnas (11)
		JGE BULLET_NO_BRICK              ;si es mayor o igual: saltar a BULLET_NO_BRICK
		MOV BULLET_COL,AX                ;columna de la bala = AX

;       Fila = (Y - BRICKS_START_Y) / BRICK_STEP_Y
		MOV AX,BULLET_Y[DI]              ;AX = Y de la bala (numero DI)
		SUB AX,BRICKS_START_Y            ;AX = AX - Y de la primera fila
		JL BULLET_NO_BRICK               ;si es menor: saltar a BULLET_NO_BRICK
		MOV DX,0                         ;DX = 0
		DIV BRICK_STEP_Y                 ;AX = DX:AX / paso entre filas, DX = resto
		CMP DX,BRICK_HEIGHT              ;comparar DX con alto del bloque
		JG BULLET_NO_BRICK               ;si es mayor: saltar a BULLET_NO_BRICK
		CMP AX,08h                       ;comparar AX con 8
		JGE BULLET_NO_BRICK              ;si es mayor o igual: saltar a BULLET_NO_BRICK
		MOV BULLET_ROW,AX                ;fila de la bala = AX
		JMP BULLET_CHECK_CELL            ;saltar a BULLET_CHECK_CELL

		BULLET_NO_BRICK:
			MOV AL,00h                   ;no choco con ningun bloque
			RET                          ;volver a quien lo llamo

;       Numero de bloque = fila x 11 + columna
		BULLET_CHECK_CELL:
		MUL BRICK_COLUMNS                ;DX:AX = AX x columnas (11)
		ADD AX,BULLET_COL                ;AX = AX + columna de la bala
		MOV SI,AX                        ;SI = AX
		CMP BRICKS[SI],00h               ;comparar bloque (numero SI) con 0
		JE BULLET_NO_BRICK               ;lugar vacio
		CMP BRICKS[SI],02h               ;comparar bloque (numero SI) con 2
		JE BULLET_HIT_METAL              ;irrompible: la bala se deshace

;       Bloque normal o ladrillo: golpearlo (DAMAGE_BRICK necesita su X y su Y)
		MOV AX,BULLET_COL                ;AX = columna de la bala
		MUL BRICK_STEP_X                 ;DX:AX = AX x paso entre columnas
		ADD AX,BRICKS_START_X            ;AX = AX + X de la primera columna
		MOV BRICK_X,AX                   ;X del bloque = AX
		MOV AX,BULLET_ROW                ;AX = fila de la bala
		MUL BRICK_STEP_Y                 ;DX:AX = AX x paso entre filas
		ADD AX,BRICKS_START_Y            ;AX = AX + Y de la primera fila
		MOV BRICK_Y,AX                   ;Y del bloque = AX
		CALL DAMAGE_BRICK                ;romperlo (o una grieta si es ladrillo)
		CALL UPDATE_SCORE_TEXT           ;escribir el puntaje en el texto
		CALL SOUND_BRICK                 ;sonido de bloque
		MOV AL,01h                       ;AL = 1
		RET                              ;volver a quien lo llamo

		BULLET_HIT_METAL:
			CALL SOUND_WALL              ;sonido de pared
			MOV AL,01h                   ;AL = 1
			RET                          ;volver a quien lo llamo
	BULLET_HITS_BRICK ENDP

	BULLET_HITS_BOSS PROC NEAR           ;la bala DI toca al jefe? AL = 1 si choco (si pego en el nucleo le hace dano)
		CMP BOSS_ALIVE,01h               ;comparar jefe vivo con 1
		JNE BULLET_MISSES_BOSS           ;si no son iguales: saltar a BULLET_MISSES_BOSS
		MOV AX,BULLET_X[DI]              ;AX = X de la bala (numero DI)
		CMP AX,BOSS_X                    ;comparar AX con X de la caja del jefe
		JL BULLET_MISSES_BOSS            ;si es menor: saltar a BULLET_MISSES_BOSS
		MOV BX,BOSS_X                    ;BX = X de la caja del jefe
		ADD BX,BOSS_WIDTH                ;BX = BX + ancho de la caja del jefe
		CMP AX,BX                        ;comparar AX con BX
		JG BULLET_MISSES_BOSS            ;si es mayor: saltar a BULLET_MISSES_BOSS
		MOV AX,BULLET_Y[DI]              ;AX = Y de la bala (numero DI)
		CMP AX,BOSS_Y                    ;comparar AX con Y de la caja del jefe
		JL BULLET_MISSES_BOSS            ;si es menor: saltar a BULLET_MISSES_BOSS
		MOV BX,BOSS_Y                    ;BX = Y de la caja del jefe
		ADD BX,BOSS_HEIGHT               ;BX = BX + alto de la caja del jefe
		CMP AX,BX                        ;comparar AX con BX
		JG BULLET_MISSES_BOSS            ;si es mayor: saltar a BULLET_MISSES_BOSS

;       Choco con el chip: si pego en el nucleo le hace dano
		MOV AX,BULLET_X[DI]              ;AX = X de la bala (numero DI)
		CMP AX,BOSS_CORE_LEFT            ;comparar AX con borde izquierdo del nucleo
		JL BULLET_NO_DAMAGE              ;si es menor: saltar a BULLET_NO_DAMAGE
		CMP AX,BOSS_CORE_RIGHT           ;comparar AX con borde derecho del nucleo
		JG BULLET_NO_DAMAGE              ;si es mayor: saltar a BULLET_NO_DAMAGE
		PUSH DI                          ;DAMAGE_BOSS usa DI: guardarlo
		CALL DAMAGE_BOSS                 ;el jefe recibe un golpe
		POP DI                           ;recuperar DI de la pila
		MOV AL,01h                       ;AL = 1
		RET                              ;volver a quien lo llamo

		BULLET_NO_DAMAGE:
			CALL SOUND_WALL              ;sonido de pared
			MOV AL,01h                   ;AL = 1
			RET                          ;volver a quien lo llamo

		BULLET_MISSES_BOSS:
			MOV AL,00h                   ;AL = 0
			RET                          ;volver a quien lo llamo
	BULLET_HITS_BOSS ENDP

	CLEAR_BOSS_AREA PROC NEAR            ;pintar de negro la caja del jefe (el chip y sus pistas de arriba)
		MOV AX,BOSS_X                    ;AX = X de la caja del jefe
		MOV SQUARE_X,AX                  ;X del cuadrito = AX
		MOV AX,BOSS_Y                    ;AX = Y de la caja del jefe
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV AX,BOSS_WIDTH                ;AX = ancho de la caja del jefe
		INC AX                           ;AX + 1
		MOV SQUARE_WIDTH,AX              ;ancho del cuadrito = AX
		MOV AX,BOSS_HEIGHT               ;AX = alto de la caja del jefe
		INC AX                           ;AX + 1
		MOV SQUARE_HEIGHT,AX             ;alto del cuadrito = AX
		MOV BL,00h                       ;BL = 0
		CALL DRAW_SQUARE                 ;pintar el cuadrito
		RET                              ;volver a quien lo llamo
	CLEAR_BOSS_AREA ENDP
	CLEAR_CHIP_AREA PROC NEAR            ;pintar de negro donde va el chip (121 x 52 desde CHIP_X, CHIP_Y)
		MOV AX,CHIP_X                    ;AX = X del chip
		MOV SQUARE_X,AX                  ;X del cuadrito = AX
		MOV AX,CHIP_Y                    ;AX = Y del chip
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV SQUARE_WIDTH,79h             ;121
		MOV SQUARE_HEIGHT,34h            ;52
		MOV BL,00h                       ;BL = 0
		CALL DRAW_SQUARE                 ;pintar el cuadrito
		RET                              ;volver a quien lo llamo
	CLEAR_CHIP_AREA ENDP

	CLEAR_BRICK_AREA PROC NEAR           ;borrar el bloque (BRICK_X, BRICK_Y) y su sombra, y volver a pintar el fondo que tenia detras
		MOV AX,BRICK_X                   ;AX = X del bloque
		MOV SQUARE_X,AX                  ;X del cuadrito = AX
		MOV AX,BRICK_Y                   ;AX = Y del bloque
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV AX,BRICK_WIDTH               ;AX = ancho del bloque
		ADD AX,02h                       ;26 pixeles + 1 de sombra = 27 (entre bloques hay 2 de espacio)
		MOV SQUARE_WIDTH,AX              ;ancho del cuadrito = AX
		MOV AX,BRICK_HEIGHT              ;AX = alto del bloque
		ADD AX,02h                       ;8 + 1 de sombra = 9
		MOV SQUARE_HEIGHT,AX             ;alto del cuadrito = AX
		MOV BL,00h                       ;BL = 0
		CALL DRAW_SQUARE                 ;pintar el cuadrito
		CALL REDRAW_BACKGROUND           ;volver a pintar el fondo
		RET                              ;volver a quien lo llamo
	CLEAR_BRICK_AREA ENDP

	START_BOSS PROC NEAR                 ;empezar la pelea con el jefe (nivel 5)
		MOV BOSS_ALIVE,01h               ;jefe vivo = 1
		MOV AL,BOSS_MAX_HP               ;AL = vida maxima del jefe
		MOV BOSS_HP,AL                   ;vida completa
		MOV GUN_TIMER,64h                ;la capsula de las balas cae en 100 cuadros
		MOV BOLT_TIMER,36h               ;el primer rayo en 54 cuadros (3 segundos)
		MOV CEILING_Y,13h                ;techo en Y = 19 (arriba esta el marco del circuito)
		MOV AH,00h                       ;AH = 00h: CX:DX = ticks desde la medianoche
		INT 1Ah                          ;DX = ticks del reloj: sirve como semilla "al azar"
		MOV RANDOM_SEED,DX               ;semilla al azar = DX
		CALL CLEAR_BOSS_AREA             ;negro detras del chip (para que no se vean estrellas adentro)
		MOV BOARD_ON,01h                 ;desde ahora el circuito es parte del fondo
		CALL DRAW_BOARD                  ;marco, pistas y contactos
		CALL DRAW_BOSS                   ;el chip
		CALL DRAW_BOSS_BAR               ;dibujar la barra de vida del jefe
		RET                              ;volver a quien lo llamo
	START_BOSS ENDP

	DRAW_BOSS PROC NEAR                  ;dibujar el chip en (CHIP_X, CHIP_Y): cuerpo, ventana, patitas, muesca y ojos

;       Rectangulos del cuerpo (CHIP_RECTS tiene medidas desde la esquina del chip)
		MOV AX,CHIP_X                    ;AX = X del chip
		MOV RECT_ORIGIN_X,AX             ;X de origen = AX
		MOV AX,CHIP_Y                    ;AX = Y del chip
		MOV RECT_ORIGIN_Y,AX             ;Y de origen = AX
		LEA SI,CHIP_RECTS                ;SI = direccion de lista del chip
		CALL DRAW_RECT_LIST              ;dibujar la lista de rectangulos
		MOV RECT_ORIGIN_X,0000h          ;las demas listas usan X y Y de la pantalla
		MOV RECT_ORIGIN_Y,0000h          ;Y de origen = 0

;       12 patitas arriba (7 de alto) y 12 abajo (6 de alto)
		MOV AX,CHIP_Y                    ;AX = Y del chip
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV SQUARE_HEIGHT,07h            ;alto del cuadrito = 7
		CALL DRAW_CHIP_PINS              ;dibujar 12 patitas
		MOV AX,CHIP_Y                    ;AX = Y del chip
		ADD AX,2Eh                       ;+46
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV SQUARE_HEIGHT,06h            ;alto del cuadrito = 6
		CALL DRAW_CHIP_PINS              ;dibujar 12 patitas

;       Muesca (lado izquierdo) y los dos ojos, pixel por pixel
		MOV SQUARE_WIDTH,01h             ;ancho del cuadrito = 1
		MOV SQUARE_HEIGHT,01h            ;alto del cuadrito = 1
		MOV AX,CHIP_X                    ;AX = X del chip
		MOV BITMAP_X,AX                  ;X del dibujo = AX
		MOV AX,CHIP_Y                    ;AX = Y del chip
		ADD AX,14h                       ;+20
		MOV BITMAP_Y,AX                  ;Y del dibujo = AX
		MOV BITMAP_WIDTH,05h             ;ancho del dibujo = 5
		MOV BITMAP_HEIGHT,0Ch            ;alto del dibujo = 12
		LEA SI,CHIP_NOTCH                ;SI = direccion de la muesca del chip
		CALL DRAW_BITMAP                 ;dibujar el dibujo

		MOV AX,CHIP_X                    ;AX = X del chip
		ADD AX,24h                       ;ojo izquierdo: +36
		MOV BITMAP_X,AX                  ;X del dibujo = AX
		MOV AX,CHIP_Y                    ;AX = Y del chip
		ADD AX,16h                       ;+22
		MOV BITMAP_Y,AX                  ;Y del dibujo = AX
		MOV BITMAP_WIDTH,14h             ;20 x 9
		MOV BITMAP_HEIGHT,09h            ;alto del dibujo = 9
		LEA SI,EYE_LEFT                  ;SI = direccion del ojo izquierdo
		CALL DRAW_BITMAP                 ;dibujar el dibujo
		MOV AX,CHIP_X                    ;AX = X del chip
		ADD AX,40h                       ;ojo derecho: +64
		MOV BITMAP_X,AX                  ;X del dibujo = AX
		LEA SI,EYE_RIGHT                 ;SI = direccion del ojo derecho
		CALL DRAW_BITMAP                 ;dibujar el dibujo
		RET                              ;volver a quien lo llamo
	DRAW_BOSS ENDP

	DRAW_CHIP_PINS PROC NEAR             ;12 patitas en Y = SQUARE_Y con alto SQUARE_HEIGHT: 2 pixeles grises + 1 de sombra magenta
		MOV AX,CHIP_X                    ;AX = X del chip
		ADD AX,04h                       ;la primera en CHIP_X + 4
		MOV PIN_X,AX                     ;X de la patita = AX
		MOV CX,0Ch                       ;12 patitas
		NEXT_CHIP_PIN:
			PUSH CX                      ;DRAW_SQUARE usa CX
			MOV AX,PIN_X                 ;AX = X de la patita
			MOV SQUARE_X,AX              ;X del cuadrito = AX
			MOV SQUARE_WIDTH,02h         ;ancho del cuadrito = 2
			MOV BL,03h                   ;gris
			CALL DRAW_SQUARE             ;pintar el cuadrito
			ADD SQUARE_X,02h             ;X del cuadrito + 2
			MOV SQUARE_WIDTH,01h         ;ancho del cuadrito = 1
			MOV BL,02h                   ;sombra magenta
			CALL DRAW_SQUARE             ;pintar el cuadrito
			ADD PIN_X,0Ah                ;la siguiente 10 pixeles a la derecha
			POP CX                       ;recuperar CX de la pila
			LOOP NEXT_CHIP_PIN           ;CX - 1; si CX no es 0: repetir NEXT_CHIP_PIN
		RET                              ;volver a quien lo llamo
	DRAW_CHIP_PINS ENDP

	XOR_CHIP_BODY PROC NEAR              ;cambiar los colores del cuerpo del chip: XOR con el color de BL (BL = 80h + color)
		MOV AX,CHIP_X                    ;AX = X del chip
		MOV SQUARE_X,AX                  ;X del cuadrito = AX
		MOV AX,CHIP_Y                    ;AX = Y del chip
		ADD AX,07h                       ;AX = AX + 7
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV SQUARE_WIDTH,79h             ;121 (con la sombra)
		MOV SQUARE_HEIGHT,27h            ;39
		CALL DRAW_SQUARE                 ;con el bit 7 de BL prendido, INT 10h hace XOR
		RET                              ;volver a quien lo llamo
	XOR_CHIP_BODY ENDP

	FLASH_BOSS PROC NEAR                 ;el chip cambia de colores (XOR con 1: gris <-> magenta, negro <-> cian). Otra vez lo deja como estaba
		MOV BL,81h                       ;BL = 81h
		CALL XOR_CHIP_BODY               ;cambiar los colores del chip
		RET                              ;volver a quien lo llamo
	FLASH_BOSS ENDP

	DRAW_BOSS_BAR PROC NEAR              ;barra de vida del jefe arriba: cuadrito magenta = vida que queda, vacio = vida perdida

		MOV SQUARE_X,8Ch                 ;marco blanco: X = 140
		MOV SQUARE_Y,08h                 ;Y = 8
		MOV SQUARE_WIDTH,52h             ;82
		MOV SQUARE_HEIGHT,08h            ;8
		MOV BL,03h                       ;BL = 3
		CALL DRAW_SQUARE                 ;pintar el cuadrito
		MOV SQUARE_X,8Dh                 ;por dentro negro
		MOV SQUARE_Y,09h                 ;Y del cuadrito = 9
		MOV SQUARE_WIDTH,50h             ;80
		MOV SQUARE_HEIGHT,06h            ;alto del cuadrito = 6
		MOV BL,00h                       ;BL = 0
		CALL DRAW_SQUARE                 ;pintar el cuadrito

		MOV AL,BOSS_HP                   ;AL = vida del jefe
		MOV DEFEAT_STEP,AL               ;cuadritos llenos que hay que dibujar
		MOV SQUARE_X,8Fh                 ;el primero en X = 143
		MOV CL,BOSS_MAX_HP               ;un lugar por cada golpe que aguanta (8)
		MOV CH,00h                       ;CH = 0

		NEXT_BOSS_BAR_PIECE:
			PUSH CX                      ;DRAW_SQUARE usa CX
			MOV SQUARE_Y,0Ah             ;Y del cuadrito = 10
			MOV SQUARE_WIDTH,08h         ;cada cuadrito: 8 x 4
			MOV SQUARE_HEIGHT,04h        ;alto del cuadrito = 4
			CMP DEFEAT_STEP,00h          ;quedan llenos?
			JE BOSS_BAR_EMPTY_PIECE      ;si son iguales: saltar a BOSS_BAR_EMPTY_PIECE
			DEC DEFEAT_STEP              ;contador - 1
			MOV BL,02h                   ;lleno: magenta
			CALL DRAW_SQUARE             ;pintar el cuadrito
			JMP BOSS_BAR_PIECE_DONE      ;saltar a BOSS_BAR_PIECE_DONE

			BOSS_BAR_EMPTY_PIECE:
			MOV BL,03h                   ;vacio: borde gris ...
			CALL DRAW_SQUARE             ;pintar el cuadrito
			INC SQUARE_X                 ;X del cuadrito + 1
			INC SQUARE_Y                 ;Y del cuadrito + 1
			MOV SQUARE_WIDTH,06h         ;... y negro por dentro
			MOV SQUARE_HEIGHT,02h        ;alto del cuadrito = 2
			MOV BL,00h                   ;BL = 0
			CALL DRAW_SQUARE             ;pintar el cuadrito
			DEC SQUARE_X                 ;X del cuadrito - 1

			BOSS_BAR_PIECE_DONE:
			ADD SQUARE_X,0Ah             ;el siguiente 10 pixeles a la derecha
			POP CX                       ;recuperar CX de la pila
			LOOP NEXT_BOSS_BAR_PIECE     ;CX - 1; si CX no es 0: repetir NEXT_BOSS_BAR_PIECE
		RET                              ;volver a quien lo llamo
	DRAW_BOSS_BAR ENDP

	UPDATE_BOSS PROC NEAR                ;cada cuadro en el nivel 5: parpadeo, capsula de balas, rayos y choque de la pelota con el jefe
		CMP CURRENT_LEVEL,05h            ;comparar nivel actual con 5
		JNE UPDATE_BOSS_DONE             ;si no son iguales: saltar a UPDATE_BOSS_DONE
		CMP BOSS_ALIVE,01h               ;comparar jefe vivo con 1
		JNE UPDATE_BOSS_DONE             ;si no son iguales: saltar a UPDATE_BOSS_DONE

;       Se acaba el parpadeo de dano?
		CMP BOSS_FLASH_TIMER,00h         ;comparar tiempo del parpadeo con 0
		JE BOSS_NOT_FLASHING             ;si son iguales: saltar a BOSS_NOT_FLASHING
		DEC BOSS_FLASH_TIMER             ;tiempo del parpadeo - 1
		JNZ BOSS_NOT_FLASHING            ;si no dio cero: saltar a BOSS_NOT_FLASHING
		CALL FLASH_BOSS                  ;volver a sus colores (XOR otra vez)
		BOSS_NOT_FLASHING:

;       Cada 100 cuadros suelta la capsula de las balas (si no las tienes)
		DEC GUN_TIMER                    ;tiempo para la capsula de balas - 1
		JNZ BOSS_BOLT_TIME               ;si no dio cero: saltar a BOSS_BOLT_TIME
		MOV GUN_TIMER,64h                ;tiempo para la capsula de balas = 100
		CALL DROP_GUN_CAPSULE            ;soltar la capsula de las balas

;       Cada 60 cuadros (unos 3 segundos) dispara un rayo desde una de sus patitas, y los rayos bajan
		BOSS_BOLT_TIME:
		DEC BOLT_TIMER                   ;tiempo para el siguiente rayo - 1
		JNZ BOSS_MOVE_BOLTS              ;si no dio cero: saltar a BOSS_MOVE_BOLTS
		MOV BOLT_TIMER,3Ch               ;tiempo para el siguiente rayo = 60
		CALL SPAWN_BOLT                  ;el chip dispara un rayo
		BOSS_MOVE_BOLTS:
		CALL UPDATE_BOLTS                ;mover los rayos

		BOSS_CHECK_BALL:
		CMP BALL_ON_PADDLE,01h           ;la pelota esta en la paleta?
		JE UPDATE_BOSS_DONE              ;si son iguales: saltar a UPDATE_BOSS_DONE
		CALL BALL_HITS_BOSS              ;revisar si la pelota toca al jefe

		UPDATE_BOSS_DONE:
			RET                          ;volver a quien lo llamo
	UPDATE_BOSS ENDP

	BALL_HITS_BOSS PROC NEAR             ;si la pelota toca al jefe rebota; si pego en el nucleo (centro) le hace dano

;       Se tocan? (como con los bloques, contando el borde)
		MOV AX,BALL_X                    ;AX = X de la pelota
		ADD AX,BALL_SIZE                 ;AX = AX + tamano de la pelota
		CMP AX,BOSS_X                    ;comparar AX con X de la caja del jefe
		JL BALL_MISSES_BOSS              ;si es menor: saltar a BALL_MISSES_BOSS
		MOV AX,BOSS_X                    ;AX = X de la caja del jefe
		ADD AX,BOSS_WIDTH                ;AX = AX + ancho de la caja del jefe
		CMP BALL_X,AX                    ;comparar X de la pelota con AX
		JG BALL_MISSES_BOSS              ;si es mayor: saltar a BALL_MISSES_BOSS
		MOV AX,BALL_Y                    ;AX = Y de la pelota
		ADD AX,BALL_SIZE                 ;AX = AX + tamano de la pelota
		CMP AX,BOSS_Y                    ;comparar AX con Y de la caja del jefe
		JL BALL_MISSES_BOSS              ;si es menor: saltar a BALL_MISSES_BOSS
		MOV AX,BOSS_Y                    ;AX = Y de la caja del jefe
		ADD AX,BOSS_HEIGHT               ;AX = AX + alto de la caja del jefe
		CMP BALL_Y,AX                    ;comparar Y de la pelota con AX
		JG BALL_MISSES_BOSS              ;si es mayor: saltar a BALL_MISSES_BOSS
		JMP BALL_TOUCHES_BOSS            ;saltar a BALL_TOUCHES_BOSS

		BALL_MISSES_BOSS:
			RET                          ;volver a quien lo llamo

;       Lo toca: la pelota vuelve a donde estaba antes (para que no se meta en el chip)
		BALL_TOUCHES_BOSS:
		MOV AX,BALL_PREV_X               ;AX = X anterior de la pelota
		MOV BALL_X,AX                    ;X de la pelota = AX
		MOV AX,BALL_PREV_Y               ;AX = Y anterior de la pelota
		MOV BALL_Y,AX                    ;Y de la pelota = AX

;       De que lado? Si antes ya estaba a la altura del chip, pego de lado
		MOV AX,BALL_Y                    ;AX = Y de la pelota
		ADD AX,BALL_SIZE                 ;AX = AX + tamano de la pelota
		CMP AX,BOSS_Y                    ;comparar AX con Y de la caja del jefe
		JL BOSS_HIT_TOP_OR_BOTTOM        ;si es menor: saltar a BOSS_HIT_TOP_OR_BOTTOM
		MOV AX,BOSS_Y                    ;AX = Y de la caja del jefe
		ADD AX,BOSS_HEIGHT               ;AX = AX + alto de la caja del jefe
		CMP BALL_Y,AX                    ;comparar Y de la pelota con AX
		JG BOSS_HIT_TOP_OR_BOTTOM        ;si es mayor: saltar a BOSS_HIT_TOP_OR_BOTTOM
		NEG BALL_VELOCITY_X              ;de lado: rebota en X
		CALL SOUND_WALL                  ;sonido de pared
		RET                              ;volver a quien lo llamo

		BOSS_HIT_TOP_OR_BOTTOM:
		NEG BALL_VELOCITY_Y              ;arriba o abajo: rebota en Y
		MOV AX,BALL_SIZE                 ;AX = tamano de la pelota
		SHR AX,1                         ;AX / 2
		ADD AX,BALL_X                    ;AX = centro de la pelota
		CMP AX,BOSS_CORE_LEFT            ;pego en el nucleo?
		JL BOSS_NO_DAMAGE                ;si es menor: saltar a BOSS_NO_DAMAGE
		CMP AX,BOSS_CORE_RIGHT           ;comparar AX con borde derecho del nucleo
		JG BOSS_NO_DAMAGE                ;si es mayor: saltar a BOSS_NO_DAMAGE
		CALL DAMAGE_BOSS                 ;si: le hace dano
		RET                              ;volver a quien lo llamo

		BOSS_NO_DAMAGE:
			CALL SOUND_WALL              ;sonido de pared
			RET                          ;volver a quien lo llamo
	BALL_HITS_BOSS ENDP

	DAMAGE_BOSS PROC NEAR                ;el jefe recibe un golpe en el nucleo
		CMP BOSS_FLASH_TIMER,00h         ;esta parpadeando por un golpe de hace un momento?
		JE BOSS_TAKES_DAMAGE             ;no: recibe el golpe
		CALL SOUND_WALL                  ;si: mientras parpadea no recibe dano (asi 2 balas juntas cuentan como 1)
		RET                              ;volver a quien lo llamo

		BOSS_TAKES_DAMAGE:
		DEC BOSS_HP                      ;vida del jefe - 1
		ADD SCORE,64h                    ;+100 puntos
		CALL UPDATE_SCORE_TEXT           ;escribir el puntaje en el texto
		CALL DRAW_BOSS_BAR               ;la barra de vida baja
		MOV AX,TONE_BOSS_HIT             ;AX = tono de golpe al jefe
		MOV CL,04h                       ;CL = 4
		CALL PLAY_SOUND                  ;sonido grave de golpe
		CMP BOSS_HP,00h                  ;se quedo sin vida?
		JE BOSS_IS_DEFEATED              ;si son iguales: saltar a BOSS_IS_DEFEATED

;       Cambia de colores por 6 cuadros
		CALL FLASH_BOSS                  ;el chip cambia de colores
		MOV BOSS_FLASH_TIMER,06h         ;tiempo del parpadeo = 6

;       Suelta el poder de las balas desde el nucleo (si todavia no lo tiene)
		BOSS_DROP_GUN:
		CALL DROP_GUN_CAPSULE            ;soltar la capsula de las balas
		RET                              ;volver a quien lo llamo

		BOSS_IS_DEFEATED:
			MOV BOSS_ALIVE,00h           ;jefe vivo = 0
			CALL BOSS_DEFEAT_SEQUENCE    ;animacion del jefe vencido
			RET                          ;volver a quien lo llamo
	DAMAGE_BOSS ENDP

	SPAWN_BOLT PROC NEAR                 ;el chip dispara un rayo desde una de sus 12 patitas de abajo (si hay menos de 3)
		MOV DI,0                         ;DI = 0
		FIND_FREE_BOLT:
			CMP BOLT_ACTIVE[DI],00h      ;este lugar esta libre?
			JE BOLT_SLOT_FOUND           ;si son iguales: saltar a BOLT_SLOT_FOUND
			ADD DI,02h                   ;DI = DI + 2
			CMP DI,06h                   ;comparar DI con 6
			JL FIND_FREE_BOLT            ;si es menor: saltar a FIND_FREE_BOLT
		RET                              ;ya hay 3 rayos cayendo

		BOLT_SLOT_FOUND:
		CALL NEXT_RANDOM                 ;AX = numero al azar
		MOV CL,04h                       ;CL = 4
		SHR AX,CL                        ;usar los bits de arriba (los de abajo se repiten mucho)
		MOV DX,0                         ;DX = 0
		MOV BX,0Ch                       ;BX = 12
		DIV BX                           ;DX = resto de dividir entre 12 = patita (0 a 11)
		MOV AX,DX                        ;AX = DX
		MOV BL,0Ah                       ;BL = 10
		MUL BL                           ;AX = patita x 10
		ADD AX,CHIP_X                    ;AX = AX + X del chip
		ADD AX,02h                       ;centrado en la pista de esa patita (CHIP_X + 5 + patita x 10, menos 3)
		MOV BOLT_X[DI],AX                ;X del rayo (numero DI) = AX
		MOV AX,BOSS_Y                    ;AX = Y de la caja del jefe
		ADD AX,BOSS_HEIGHT               ;AX = AX + alto de la caja del jefe
		ADD AX,02h                       ;justo debajo del chip (Y = 86)
		MOV BOLT_Y[DI],AX                ;Y del rayo (numero DI) = AX
		MOV BOLT_ACTIVE[DI],01h          ;rayo cayendo (numero DI) = 1
		CALL DRAW_BOLT                   ;dibujar el rayo
		MOV AX,TONE_ZAP                  ;AX = tono del rayo
		MOV CL,01h                       ;CL = 1
		CALL PLAY_SOUND                  ;zap!
		RET                              ;volver a quien lo llamo
	SPAWN_BOLT ENDP

	DRAW_BOLT PROC NEAR                  ;dibujar el rayo DI (DI = 0, 2 o 4)
		PUSH DI                          ;DRAW_BITMAP usa DI
		MOV AX,BOLT_X[DI]                ;AX = X del rayo (numero DI)
		MOV BITMAP_X,AX                  ;X del dibujo = AX
		MOV AX,BOLT_Y[DI]                ;AX = Y del rayo (numero DI)
		MOV BITMAP_Y,AX                  ;Y del dibujo = AX
		MOV BITMAP_WIDTH,07h             ;7 x 11
		MOV BITMAP_HEIGHT,0Bh            ;alto del dibujo = 11
		MOV SQUARE_WIDTH,01h             ;ancho del cuadrito = 1
		MOV SQUARE_HEIGHT,01h            ;alto del cuadrito = 1
		LEA SI,BOLT_PICTURE              ;SI = direccion del dibujo del rayo
		CALL DRAW_BITMAP                 ;dibujar el dibujo
		POP DI                           ;recuperar DI de la pila
		RET                              ;volver a quien lo llamo
	DRAW_BOLT ENDP

	ERASE_BOLT PROC NEAR                 ;borrar el rayo DI y volver a pintar el fondo (estrellas y pistas)
		MOV AX,BOLT_X[DI]                ;AX = X del rayo (numero DI)
		MOV SQUARE_X,AX                  ;X del cuadrito = AX
		MOV AX,BOLT_Y[DI]                ;AX = Y del rayo (numero DI)
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV SQUARE_WIDTH,07h             ;ancho del cuadrito = 7
		MOV SQUARE_HEIGHT,0Bh            ;alto del cuadrito = 11
		MOV BL,00h                       ;BL = 0
		CALL DRAW_SQUARE                 ;pintar el cuadrito
		CALL REDRAW_BACKGROUND           ;volver a pintar el fondo
		RET                              ;volver a quien lo llamo
	ERASE_BOLT ENDP

	UPDATE_BOLTS PROC NEAR               ;cada cuadro: borrar, bajar, revisar si tocan la paleta y dibujar los 3 rayos
		MOV DI,0                         ;DI = 0

		NEXT_BOLT:
			CMP BOLT_ACTIVE[DI],01h      ;esta cayendo?
			JNE BOLT_FINISHED            ;si no son iguales: saltar a BOLT_FINISHED
			CALL ERASE_BOLT              ;borrar el rayo
			MOV AX,BOLT_SPEED            ;AX = velocidad del rayo
			ADD BOLT_Y[DI],AX            ;bajar
			CMP BOLT_Y[DI],0B9h          ;llego abajo (Y = 185)?
			JG BOLT_GONE                 ;si es mayor: saltar a BOLT_GONE
			CALL BOLT_HITS_PADDLE        ;toco la paleta?
			CMP AL,01h                   ;comparar AL con 1
			JE BOLT_ZAPS_PADDLE          ;si son iguales: saltar a BOLT_ZAPS_PADDLE
			CALL DRAW_BOLT               ;no: dibujarlo en su nueva posicion
			JMP BOLT_FINISHED            ;saltar a BOLT_FINISHED

			BOLT_GONE:
			MOV BOLT_ACTIVE[DI],00h      ;el rayo desaparece

		BOLT_FINISHED:
			ADD DI,02h                   ;DI = DI + 2
			CMP DI,06h                   ;ya revise los 3?
			JL NEXT_BOLT                 ;si es menor: saltar a NEXT_BOLT
		RET                              ;volver a quien lo llamo

		BOLT_ZAPS_PADDLE:                ;el rayo le pego a la paleta: se pierde una vida
			MOV BOLT_ACTIVE[DI],00h      ;rayo cayendo (numero DI) = 0
			CALL LOSE_LIFE               ;(LOSE_LIFE tambien borra los otros rayos)
			RET                          ;volver a quien lo llamo
	UPDATE_BOLTS ENDP

	BOLT_HITS_PADDLE PROC NEAR           ;el rayo DI toca la paleta? AL = 1 si (como con los bloques, contando el borde)
		MOV AL,00h                       ;AL = 0
		MOV BX,BOLT_X[DI]                ;BX = X del rayo (numero DI)
		ADD BX,06h                       ;borde derecho del rayo
		CMP BX,PADDLE_X                  ;comparar BX con X de la paleta
		JL BOLT_MISSES_PADDLE            ;si es menor: saltar a BOLT_MISSES_PADDLE
		MOV BX,PADDLE_X                  ;BX = X de la paleta
		ADD BX,PADDLE_WIDTH              ;BX = BX + ancho de la paleta
		CMP BOLT_X[DI],BX                ;comparar X del rayo (numero DI) con BX
		JG BOLT_MISSES_PADDLE            ;si es mayor: saltar a BOLT_MISSES_PADDLE
		MOV BX,BOLT_Y[DI]                ;BX = Y del rayo (numero DI)
		ADD BX,0Ah                       ;borde de abajo del rayo
		CMP BX,PADDLE_Y                  ;comparar BX con Y de la paleta
		JL BOLT_MISSES_PADDLE            ;si es menor: saltar a BOLT_MISSES_PADDLE
		MOV BX,PADDLE_Y                  ;BX = Y de la paleta
		ADD BX,PADDLE_HEIGHT             ;BX = BX + alto de la paleta
		CMP BOLT_Y[DI],BX                ;comparar Y del rayo (numero DI) con BX
		JG BOLT_MISSES_PADDLE            ;si es mayor: saltar a BOLT_MISSES_PADDLE
		MOV AL,01h                       ;AL = 1
		BOLT_MISSES_PADDLE:
			RET                          ;volver a quien lo llamo
	BOLT_HITS_PADDLE ENDP

	CLEAR_BOLTS PROC NEAR                ;borrar todos los rayos que esten cayendo
		MOV DI,0                         ;DI = 0
		NEXT_BOLT_TO_CLEAR:
			CMP BOLT_ACTIVE[DI],01h      ;comparar rayo cayendo (numero DI) con 1
			JNE BOLT_CLEARED             ;si no son iguales: saltar a BOLT_CLEARED
			CALL ERASE_BOLT              ;borrar el rayo
			MOV BOLT_ACTIVE[DI],00h      ;rayo cayendo (numero DI) = 0
			BOLT_CLEARED:
			ADD DI,02h                   ;DI = DI + 2
			CMP DI,06h                   ;comparar DI con 6
			JL NEXT_BOLT_TO_CLEAR        ;si es menor: saltar a NEXT_BOLT_TO_CLEAR
		RET                              ;volver a quien lo llamo
	CLEAR_BOLTS ENDP
	DROP_GUN_CAPSULE PROC NEAR           ;el jefe suelta la capsula de las balas desde su nucleo (si no la tiene ya)
		CMP HAS_GUN,01h                  ;ya tiene balas?
		JE DROP_GUN_DONE                 ;si son iguales: saltar a DROP_GUN_DONE
		CMP CAPSULE_ACTIVE,01h           ;ya hay una capsula cayendo?
		JE DROP_GUN_DONE                 ;si son iguales: saltar a DROP_GUN_DONE
		MOV CAPSULE_TYPE,03h             ;tipo 3 = balas
		MOV CAPSULE_WIDTH,04h            ;5 pixeles de ancho
		MOV CAPSULE_HEIGHT,08h           ;9 pixeles de alto
		MOV AX,CHIP_X                    ;AX = X del chip
		ADD AX,3Ah                       ;centro del chip (99 + 58 = 157)
		MOV CAPSULE_X,AX                 ;X de la capsula = AX
		MOV AX,BOSS_Y                    ;AX = Y de la caja del jefe
		ADD AX,BOSS_HEIGHT               ;AX = AX + alto de la caja del jefe
		ADD AX,03h                       ;justo debajo del chip (Y = 87)
		MOV CAPSULE_Y,AX                 ;Y de la capsula = AX
		MOV CAPSULE_ACTIVE,01h           ;capsula cayendo = 1
		DROP_GUN_DONE:
			RET                          ;volver a quien lo llamo
	DROP_GUN_CAPSULE ENDP

	FLUSH_KEYS PROC NEAR                 ;sacar todas las teclas guardadas
		FLUSH_KEYS_LOOP:
			MOV AH,01h                   ;AH = 01h: hay una tecla? (ZF = 1 si no hay)
			INT 16h                      ;hay una tecla guardada?
			JZ FLUSH_KEYS_DONE           ;si dio cero: saltar a FLUSH_KEYS_DONE
			MOV AH,00h                   ;AH = 00h: sacar la tecla (AH = codigo, AL = letra)
			INT 16h                      ;sacarla
			JMP FLUSH_KEYS_LOOP          ;saltar a FLUSH_KEYS_LOOP
		FLUSH_KEYS_DONE:
			RET                          ;volver a quien lo llamo
	FLUSH_KEYS ENDP

	WAIT_FOR_SPACE_KEY PROC NEAR         ;vaciar el teclado y esperar ESPACIO (con la musica sonando)
		CALL FLUSH_KEYS                  ;vaciar el teclado
		WAIT_SPACE_LOOP:
			CALL UPDATE_MUSIC            ;seguir la musica
			MOV AH,01h                   ;AH = 01h: hay una tecla? (ZF = 1 si no hay)
			INT 16h                      ;hay una tecla?
			JZ WAIT_SPACE_LOOP           ;no: seguir con la musica
			MOV AH,00h                   ;AH = 00h: sacar la tecla (AH = codigo, AL = letra)
			INT 16h                      ;sacarla
			CMP AL,' '                   ;es ESPACIO?
			JNE WAIT_SPACE_LOOP          ;si no son iguales: saltar a WAIT_SPACE_LOOP
		RET                              ;volver a quien lo llamo
	WAIT_FOR_SPACE_KEY ENDP

	BIG_TYPE_TEXT PROC NEAR              ;letras grandes una por una con pitido: SI = texto, (BITMAP_X, BITMAP_Y), BL = color
		BIG_TYPE_NEXT:
			MOV AL,[SI]                  ;AL = el dato al que apunta SI
			CMP AL,'$'                   ;se acabo el texto?
			JE BIG_TYPE_DONE             ;si son iguales: saltar a BIG_TYPE_DONE
			MOV ONE_LETTER,AL            ;un texto con esa sola letra
			PUSH SI                      ;guardar SI en la pila
			PUSH BX                      ;guardar BX en la pila
			LEA SI,ONE_LETTER            ;SI = direccion de ONE_LETTER
			CALL DRAW_BIG_TEXT           ;dibuja la letra y mueve BITMAP_X a la derecha
			MOV AX,0002h                 ;AX = 2
			CALL TYPE_PAUSE              ;pitido y pausa
			POP BX                       ;recuperar BX de la pila
			POP SI                       ;recuperar SI de la pila
			INC SI                       ;SI + 1
			JMP BIG_TYPE_NEXT            ;saltar a BIG_TYPE_NEXT
		BIG_TYPE_DONE:
			RET                          ;volver a quien lo llamo
	BIG_TYPE_TEXT ENDP

	BOSS_DEFEAT_SEQUENCE PROC NEAR       ;jefe vencido: se apagan los ojos, el chip se apaga con colores y sale YOU DEFEATED THE BOSS!

		CALL STOP_MUSIC                  ;se para la musica del jefe
		MOV WAIT_SKIPPABLE,00h           ;que las teclas no se salten la animacion
		MOV CAPSULE_ACTIVE,00h           ;capsula cayendo = 0
		MOV BULLET_ACTIVE,00h            ;bala volando = 0
		MOV [BULLET_ACTIVE+2],00h        ;bala volando (+2) = 0
		CALL CLEAR_BOLTS                 ;se borran los rayos
		MOV BL,03h                       ;BL = 3
		CALL DRAW_PADDLE                 ;que la paleta se vea durante la animacion
		CMP BOSS_FLASH_TIMER,00h         ;estaba con los colores cambiados?
		JE DEFEAT_EYES_OFF               ;si son iguales: saltar a DEFEAT_EYES_OFF
		CALL FLASH_BOSS                  ;volver a sus colores
		MOV BOSS_FLASH_TIMER,00h         ;tiempo del parpadeo = 0

;       1) Se apagan los ojos (se pintan de negro)
		DEFEAT_EYES_OFF:
		MOV AX,CHIP_X                    ;AX = X del chip
		ADD AX,29h                       ;ojo izquierdo: X = CHIP_X + 41
		MOV SQUARE_X,AX                  ;X del cuadrito = AX
		MOV AX,CHIP_Y                    ;AX = Y del chip
		ADD AX,19h                       ;Y = CHIP_Y + 25
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV SQUARE_WIDTH,07h             ;la parte magenta del ojo: 7 x 3
		MOV SQUARE_HEIGHT,03h            ;alto del cuadrito = 3
		MOV BL,00h                       ;BL = 0
		CALL DRAW_SQUARE                 ;pintar el cuadrito
		ADD SQUARE_X,1Fh                 ;ojo derecho: 31 pixeles a la derecha
		CALL DRAW_SQUARE                 ;pintar el cuadrito
		MOV AX,TONE_LIFE_LOST            ;AX = tono de vida perdida
		MOV CL,01h                       ;CL = 1
		CALL PLAY_SOUND                  ;hacer sonar el efecto
		MOV AX,000Ch                     ;AX = 12
		CALL WAIT_TICKS                  ;un momento con los ojos apagados
		CALL SPEAKER_OFF                 ;apagar el parlante

;       2) Se apaga cambiando de colores: XOR con 1, 2 y 3 varias veces, con un tono que baja
		MOV DEFEAT_STEP,0Ch              ;12 cambios
		MOV DEFEAT_TONE,0600h            ;tono que baja = 0600h
		DEFEAT_COLORS_LOOP:
			MOV AL,DEFEAT_STEP           ;AL = contador
			MOV AH,00h                   ;AH = 0
			MOV BL,03h                   ;BL = 3
			DIV BL                       ;AH = DEFEAT_STEP mod 3 (0, 1 o 2)
			MOV BL,AH                    ;BL = AH
			INC BL                       ;color 1, 2 o 3
			OR BL,80h                    ;XOR
			CALL XOR_CHIP_BODY           ;el cuerpo del chip cambia de colores
			MOV AX,DEFEAT_TONE           ;AX = tono que baja
			MOV CL,01h                   ;CL = 1
			CALL PLAY_SOUND              ;hacer sonar el efecto
			ADD DEFEAT_TONE,0300h        ;el tono baja cada vez (divisor mas grande = mas grave)
			MOV AX,0002h                 ;AX = 2
			CALL WAIT_TICKS              ;esperar AX ticks
			DEC DEFEAT_STEP              ;contador - 1
			JNZ DEFEAT_COLORS_LOOP       ;si no dio cero: saltar a DEFEAT_COLORS_LOOP
		CALL SPEAKER_OFF                 ;apagar el parlante

;       3) Se apaga de arriba hacia abajo (franjas negras de 4 pixeles)
		MOV AX,BOSS_X                    ;AX = X de la caja del jefe
		MOV SQUARE_X,AX                  ;X del cuadrito = AX
		MOV AX,BOSS_Y                    ;AX = Y de la caja del jefe
		MOV SQUARE_Y,AX                  ;Y del cuadrito = AX
		MOV AX,BOSS_WIDTH                ;AX = ancho de la caja del jefe
		INC AX                           ;AX + 1
		MOV SQUARE_WIDTH,AX              ;ancho del cuadrito = AX
		MOV SQUARE_HEIGHT,04h            ;alto del cuadrito = 4
		MOV DEFEAT_STEP,11h              ;17 franjas x 4 = 68 pixeles (la caja del jefe mide 66)
		DEFEAT_WIPE_LOOP:
			MOV BL,00h                   ;BL = 0
			CALL DRAW_SQUARE             ;pintar el cuadrito
			ADD SQUARE_Y,04h             ;Y del cuadrito + 4
			MOV AX,0001h                 ;AX = 1
			CALL WAIT_TICKS              ;esperar AX ticks
			DEC DEFEAT_STEP              ;contador - 1
			JNZ DEFEAT_WIPE_LOOP         ;si no dio cero: saltar a DEFEAT_WIPE_LOOP
		MOV AX,0009h                     ;AX = 9
		CALL WAIT_TICKS                  ;esperar AX ticks

;       4) Pantalla: YOU DEFEATED THE BOSS! con letras pixeladas grandes
		CALL CLEAR_SCREEN                ;borrar la pantalla
		CALL DRAW_MENU_STARS             ;estrellas y marco, como en el menu
		LEA SI,FRAME_RECTS               ;SI = direccion de lista del marco
		CALL DRAW_RECT_LIST              ;dibujar la lista de rectangulos
		MOV SQUARE_WIDTH,02h             ;letras de 16 x 24
		MOV SQUARE_HEIGHT,03h            ;alto del cuadrito = 3
		MOV BITMAP_X,40h                 ;'YOU DEFEATED' = 12 x 16 = 192 -> X = (320 - 192) / 2 = 64
		MOV BITMAP_Y,38h                 ;Y = 56
		LEA SI,TEXT_DEFEATED_1           ;SI = direccion del texto 'YOU DEFEATED'
		MOV BL,02h                       ;magenta
		CALL BIG_TYPE_TEXT               ;letras grandes una por una
		MOV BITMAP_X,58h                 ;'THE BOSS!' = 9 x 16 = 144 -> X = 88
		MOV BITMAP_Y,60h                 ;Y = 96
		LEA SI,TEXT_DEFEATED_2           ;SI = direccion del texto 'THE BOSS!'
		MOV BL,01h                       ;cian
		CALL BIG_TYPE_TEXT               ;letras grandes una por una

		MOV DH,15h                       ;fila 21
		MOV DL,0Eh                       ;columna 14
		LEA SI,TEXT_PRESS_SPACE          ;SI = direccion del texto 'PRESS SPACE'
		CALL PRINT_TEXT                  ;escribir el texto
		LEA SI,MUSIC_VICTORY             ;SI = direccion de la cancion de victoria
		CALL PLAY_MUSIC                  ;musica de victoria
		CALL WAIT_FOR_SPACE_KEY          ;esperar ESPACIO

		MOV WAIT_SKIPPABLE,01h           ;espera que se puede saltar = 1
		MOV GAME_WON,01h                 ;gano el juego
		MOV GAME_ACTIVE,00h              ;-> pantalla YOU WIN con el puntaje
		RET                              ;volver a quien lo llamo
	BOSS_DEFEAT_SEQUENCE ENDP


;   =====================================================================
;   PASO 18: estrellas de fondo en los niveles y musica de fondo
;   =====================================================================

	MAKE_STARS PROC NEAR                 ;calcular 50 estrellas "al azar" (siempre las mismas) entre STARS_MIN_Y y STARS_MIN_Y + STARS_RANGE_Y
		MOV RANDOM_SEED,1234h            ;misma semilla = mismas estrellas
		MOV SI,0                         ;SI = numero de estrella (para el color, que es DB)
		MOV DI,0                         ;DI = SI x 2 (para X y Y, que son DW)

		NEXT_STAR_TO_MAKE:
			CALL NEXT_RANDOM             ;AX = numero al azar
			MOV DX,0                     ;DX = 0
			MOV BX,0136h                 ;310
			DIV BX                       ;DX = resto (0 a 309)
			ADD DX,05h                   ;DX = DX + 5
			MOV STARS_X[DI],DX           ;X de 5 a 314
			CALL NEXT_RANDOM             ;AX = numero al azar
			MOV DX,0                     ;DX = 0
			DIV STARS_RANGE_Y            ;AX = DX:AX / rango de Y de las estrellas, DX = resto
			ADD DX,STARS_MIN_Y           ;DX = DX + Y minima de las estrellas
			MOV STARS_Y[DI],DX           ;Y de la estrella (numero DI) = DX
			CALL NEXT_RANDOM             ;AX = numero al azar
			AND AL,03h                   ;color 0 a 3
			JNZ STAR_COLOR_OK            ;si no dio cero: saltar a STAR_COLOR_OK
			MOV AL,03h                   ;0 seria negro: usar blanco
			STAR_COLOR_OK:
			MOV STARS_COLOR[SI],AL       ;color de la estrella (numero SI) = AL
			INC SI                       ;SI + 1
			ADD DI,02h                   ;DI = DI + 2
			CMP SI,STAR_COUNT            ;ya estan las 50?
			JL NEXT_STAR_TO_MAKE         ;si es menor: saltar a NEXT_STAR_TO_MAKE
		RET                              ;volver a quien lo llamo
	MAKE_STARS ENDP

	DRAW_STARS PROC NEAR                 ;pintar las 50 estrellas (un pixel cada una)
		MOV SI,0                         ;SI = 0
		MOV DI,0                         ;DI = 0
		NEXT_STAR_TO_DRAW:
			MOV CX,STARS_X[DI]           ;CX = X de la estrella (numero DI)
			MOV DX,STARS_Y[DI]           ;DX = Y de la estrella (numero DI)
			MOV AL,STARS_COLOR[SI]       ;AL = color de la estrella (numero SI)
			MOV AH,0Ch                   ;pintar un pixel
			MOV BH,00h                   ;BH = 0
			INT 10h                      ;BIOS video: pintar el pixel (CX, DX) con el color AL
			INC SI                       ;SI + 1
			ADD DI,02h                   ;DI = DI + 2
			CMP SI,STAR_COUNT            ;comparar SI con cantidad de estrellas
			JL NEXT_STAR_TO_DRAW         ;si es menor: saltar a NEXT_STAR_TO_DRAW
		RET                              ;volver a quien lo llamo
	DRAW_STARS ENDP

	DRAW_MENU_STARS PROC NEAR            ;estrellas en toda la pantalla (menu y jefe vencido)
		MOV STARS_MIN_Y,06h              ;Y de 6 ...
		MOV STARS_RANGE_Y,0BAh           ;... a 191
		CALL MAKE_STARS                  ;calcular las estrellas
		CALL DRAW_STARS                  ;pintar las estrellas
		RET                              ;volver a quien lo llamo
	DRAW_MENU_STARS ENDP

	DRAW_GAME_STARS PROC NEAR            ;estrellas en los niveles: entre el puntaje y la paleta
		MOV STARS_MIN_Y,14h              ;Y de 20 ...
		MOV STARS_RANGE_Y,98h            ;... a 171 (abajo esta la paleta)
		CALL MAKE_STARS                  ;calcular las estrellas
		CALL DRAW_STARS                  ;pintar las estrellas
		RET                              ;volver a quien lo llamo
	DRAW_GAME_STARS ENDP

	REDRAW_BACKGROUND PROC NEAR          ;volver a pintar el fondo dentro de (SQUARE_X, SQUARE_Y, SQUARE_WIDTH, SQUARE_HEIGHT):
	                                     ;las estrellas y, en el nivel 5, el circuito (se usa despues de borrar algo de negro)
		PUSH SI                          ;guardar todo lo que puede estar usando quien llama
		PUSH DI                          ;guardar DI en la pila
		PUSH AX                          ;guardar AX en la pila
		PUSH BX                          ;guardar BX en la pila
		PUSH CX                          ;guardar CX en la pila
		PUSH DX                          ;guardar DX en la pila

		MOV AX,SQUARE_X                  ;AX = X del cuadrito
		ADD AX,SQUARE_WIDTH              ;AX = AX + ancho del cuadrito
		MOV RECT_RIGHT,AX                ;borde derecho (sin incluir)
		MOV AX,SQUARE_Y                  ;AX = Y del cuadrito
		ADD AX,SQUARE_HEIGHT             ;AX = AX + alto del cuadrito
		MOV RECT_BOTTOM,AX               ;borde de abajo (sin incluir)

		CALL REDRAW_STARS_IN_RECT        ;pintar las estrellas de la zona
		CMP BOARD_ON,01h                 ;hay circuito?
		JNE REDRAW_BACKGROUND_DONE       ;si no son iguales: saltar a REDRAW_BACKGROUND_DONE
		CALL DRAW_BOARD_IN_RECT          ;pintar el circuito de la zona

		REDRAW_BACKGROUND_DONE:
		POP DX                           ;recuperar DX de la pila
		POP CX                           ;recuperar CX de la pila
		POP BX                           ;recuperar BX de la pila
		POP AX                           ;recuperar AX de la pila
		POP DI                           ;recuperar DI de la pila
		POP SI                           ;recuperar SI de la pila
		RET                              ;volver a quien lo llamo
	REDRAW_BACKGROUND ENDP

	REDRAW_STARS_IN_RECT PROC NEAR       ;pintar las estrellas que esten dentro de SQUARE_X..RECT_RIGHT, SQUARE_Y..RECT_BOTTOM
		MOV SI,0                         ;SI = 0
		MOV DI,0                         ;DI = 0
		NEXT_STAR_TO_CHECK:
			MOV CX,STARS_X[DI]           ;CX = X de la estrella (numero DI)
			CMP CX,SQUARE_X              ;comparar CX con X del cuadrito
			JL STAR_OUTSIDE              ;a la izquierda del rectangulo
			CMP CX,RECT_RIGHT            ;comparar CX con borde derecho
			JGE STAR_OUTSIDE             ;a la derecha
			MOV DX,STARS_Y[DI]           ;DX = Y de la estrella (numero DI)
			CMP DX,SQUARE_Y              ;comparar DX con Y del cuadrito
			JL STAR_OUTSIDE              ;arriba
			CMP DX,RECT_BOTTOM           ;comparar DX con borde de abajo
			JGE STAR_OUTSIDE             ;abajo
			MOV AL,STARS_COLOR[SI]       ;esta adentro: pintarla otra vez
			MOV AH,0Ch                   ;AH = 0Ch: pintar el pixel (CX, DX) con el color AL
			MOV BH,00h                   ;BH = 0
			INT 10h                      ;BIOS video: pintar el pixel (CX, DX) con el color AL
			STAR_OUTSIDE:
			INC SI                       ;SI + 1
			ADD DI,02h                   ;DI = DI + 2
			CMP SI,STAR_COUNT            ;comparar SI con cantidad de estrellas
			JL NEXT_STAR_TO_CHECK        ;si es menor: saltar a NEXT_STAR_TO_CHECK
		RET                              ;volver a quien lo llamo
	REDRAW_STARS_IN_RECT ENDP

	DRAW_BOARD PROC NEAR                 ;dibujar todo el circuito del nivel 5 (marco, pistas y contactos)
		MOV SQUARE_X,0000h               ;la zona es toda la pantalla
		MOV SQUARE_Y,0000h               ;Y del cuadrito = 0
		MOV RECT_RIGHT,0140h             ;320
		MOV RECT_BOTTOM,00C8h            ;200
		CALL DRAW_BOARD_IN_RECT          ;pintar el circuito de la zona
		RET                              ;volver a quien lo llamo
	DRAW_BOARD ENDP

	DRAW_BOARD_IN_RECT PROC NEAR         ;pintar la parte de cada rectangulo del circuito que cae dentro de SQUARE_X..RECT_RIGHT, SQUARE_Y..RECT_BOTTOM
		LEA SI,BOARD_RECTS               ;SI = direccion de lista del circuito
		MOV CX,[SI]                      ;cuantos rectangulos
		ADD SI,02h                       ;SI = SI + 2
		NEXT_BOARD_RECT:
			PUSH CX                      ;guardar CX en la pila
			CALL CLIP_BOARD_RECT         ;CLIP_LEFT..CLIP_RIGHT, CLIP_TOP..CLIP_BOTTOM = la parte que cae adentro
			CMP AL,01h                   ;cae algo adentro?
			JNE BOARD_RECT_DONE          ;si no son iguales: saltar a BOARD_RECT_DONE
			CALL PAINT_BOARD_RECT        ;pintar la parte recortada
			BOARD_RECT_DONE:
			ADD SI,0Ch                   ;siguiente (6 numeros x 2 bytes = 12)
			POP CX                       ;recuperar CX de la pila
			LOOP NEXT_BOARD_RECT         ;CX - 1; si CX no es 0: repetir NEXT_BOARD_RECT
		RET                              ;volver a quien lo llamo
	DRAW_BOARD_IN_RECT ENDP

	CLIP_BOARD_RECT PROC NEAR            ;el rectangulo SI (X, Y, ancho, alto) recortado a la zona. AL = 1 si queda algo
;       Izquierda = el mayor de X y SQUARE_X
		MOV AX,[SI]                      ;AX = el dato al que apunta SI
		CMP AX,SQUARE_X                  ;comparar AX con X del cuadrito
		JGE CLIP_LEFT_OK                 ;si es mayor o igual: saltar a CLIP_LEFT_OK
		MOV AX,SQUARE_X                  ;AX = X del cuadrito
		CLIP_LEFT_OK:
		MOV CLIP_LEFT,AX                 ;borde izquierdo recortado = AX
;       Derecha = el menor de X + ancho y RECT_RIGHT
		MOV AX,[SI]                      ;AX = el dato al que apunta SI
		ADD AX,[SI+4]                    ;AX = AX + el dato en SI + 4
		CMP AX,RECT_RIGHT                ;comparar AX con borde derecho
		JLE CLIP_RIGHT_OK                ;si es menor o igual: saltar a CLIP_RIGHT_OK
		MOV AX,RECT_RIGHT                ;AX = borde derecho
		CLIP_RIGHT_OK:
		MOV CLIP_RIGHT,AX                ;borde derecho recortado = AX
;       Arriba = el mayor de Y y SQUARE_Y
		MOV AX,[SI+2]                    ;AX = el dato en SI + 2
		CMP AX,SQUARE_Y                  ;comparar AX con Y del cuadrito
		JGE CLIP_TOP_OK                  ;si es mayor o igual: saltar a CLIP_TOP_OK
		MOV AX,SQUARE_Y                  ;AX = Y del cuadrito
		CLIP_TOP_OK:
		MOV CLIP_TOP,AX                  ;borde de arriba recortado = AX
;       Abajo = el menor de Y + alto y RECT_BOTTOM
		MOV AX,[SI+2]                    ;AX = el dato en SI + 2
		ADD AX,[SI+6]                    ;AX = AX + el dato en SI + 6
		CMP AX,RECT_BOTTOM               ;comparar AX con borde de abajo
		JLE CLIP_BOTTOM_OK               ;si es menor o igual: saltar a CLIP_BOTTOM_OK
		MOV AX,RECT_BOTTOM               ;AX = borde de abajo
		CLIP_BOTTOM_OK:
		MOV CLIP_BOTTOM,AX               ;borde de abajo recortado = AX
;       Queda algo? (izquierda < derecha y arriba < abajo)
		MOV AL,00h                       ;AL = 0
		MOV BX,CLIP_LEFT                 ;BX = borde izquierdo recortado
		CMP BX,CLIP_RIGHT                ;comparar BX con borde derecho recortado
		JGE CLIP_DONE                    ;si es mayor o igual: saltar a CLIP_DONE
		MOV BX,CLIP_TOP                  ;BX = borde de arriba recortado
		CMP BX,CLIP_BOTTOM               ;comparar BX con borde de abajo recortado
		JGE CLIP_DONE                    ;si es mayor o igual: saltar a CLIP_DONE
		MOV AL,01h                       ;AL = 1
		CLIP_DONE:
			RET                          ;volver a quien lo llamo
	CLIP_BOARD_RECT ENDP

	PAINT_BOARD_RECT PROC NEAR           ;pintar CLIP_LEFT..CLIP_RIGHT, CLIP_TOP..CLIP_BOTTOM con el color del rectangulo SI
		MOV AX,[SI+8]                    ;AX = el dato en SI + 8
		MOV BOARD_COLOR,AL               ;color
		MOV AX,[SI+0Ah]                  ;AX = el dato en SI + 10
		MOV BOARD_DOTTED,AL              ;punteada?
		MOV DX,CLIP_TOP                  ;DX = borde de arriba recortado
		BOARD_ROW:
			MOV CX,CLIP_LEFT             ;CX = borde izquierdo recortado
			BOARD_PIXEL:
				CMP BOARD_DOTTED,01h     ;punteada: solo los pixeles donde X + Y es par
				JNE BOARD_PAINT_PIXEL    ;si no son iguales: saltar a BOARD_PAINT_PIXEL
				MOV AX,CX                ;AX = CX
				ADD AX,DX                ;AX = AX + DX
				TEST AL,01h              ;X + Y impar?
				JNZ BOARD_NEXT_PIXEL     ;si: este no se pinta
				BOARD_PAINT_PIXEL:
				MOV AH,0Ch               ;pintar un pixel
				MOV AL,BOARD_COLOR       ;AL = color del rectangulo
				MOV BH,00h               ;BH = 0
				INT 10h                  ;BIOS video: pintar el pixel (CX, DX) con el color AL
				BOARD_NEXT_PIXEL:
				INC CX                   ;CX + 1
				CMP CX,CLIP_RIGHT        ;comparar CX con borde derecho recortado
				JL BOARD_PIXEL           ;si es menor: saltar a BOARD_PIXEL
			INC DX                       ;DX + 1
			CMP DX,CLIP_BOTTOM           ;comparar DX con borde de abajo recortado
			JL BOARD_ROW                 ;si es menor: saltar a BOARD_ROW
		RET                              ;volver a quien lo llamo
	PAINT_BOARD_RECT ENDP

	SET_SPEAKER_TONE PROC NEAR           ;hacer sonar el parlante con el divisor AX (sin tiempo: lo usan la musica y PLAY_SOUND)
		MOV SPEAKER_DIVISOR,AX           ;anotar que tono suena
		PUSH AX                          ;guardar AX en la pila
		MOV AL,0B6h                      ;canal 2 del timer 8253, byte bajo y luego alto, onda cuadrada
		OUT 43h,AL                       ;mandar AL al control del timer 8253
		POP AX                           ;recuperar AX de la pila
		OUT 42h,AL                       ;byte bajo del divisor
		MOV AL,AH                        ;AL = AH
		OUT 42h,AL                       ;byte alto
		IN AL,61h                        ;AL = puerto del parlante
		OR AL,03h                        ;conectar el timer al parlante (bits 0 y 1)
		OUT 61h,AL                       ;mandar AL al puerto del parlante
		RET                              ;volver a quien lo llamo
	SET_SPEAKER_TONE ENDP

	PLAY_MUSIC PROC NEAR                 ;empezar la cancion SI (si ya esta sonando esa misma, sigue sin empezar de nuevo)
		CMP MUSIC_PLAYING,01h            ;comparar cancion sonando con 1
		JNE START_NEW_SONG               ;si no son iguales: saltar a START_NEW_SONG
		CMP MUSIC_START,SI               ;es la misma cancion?
		JE PLAY_MUSIC_DONE               ;si: que siga
		START_NEW_SONG:
		MOV MUSIC_START,SI               ;inicio de la cancion = SI
		MOV MUSIC_POS,SI                 ;nota actual = SI
		MOV MUSIC_PLAYING,01h            ;cancion sonando = 1
		CALL START_MUSIC_NOTE            ;empezar la nota
		PLAY_MUSIC_DONE:
			RET                          ;volver a quien lo llamo
	PLAY_MUSIC ENDP

	STOP_MUSIC PROC NEAR                 ;parar la cancion
		MOV MUSIC_PLAYING,00h            ;cancion sonando = 0
		CALL SPEAKER_OFF                 ;apagar el parlante
		RET                              ;volver a quien lo llamo
	STOP_MUSIC ENDP

	START_MUSIC_NOTE PROC NEAR           ;empezar la nota MUSIC_POS: calcular el tick en que termina
		MOV SI,MUSIC_POS                 ;SI = nota actual
		MOV AX,[SI]                      ;divisor de la nota
		CMP AX,0FFFFh                    ;es el final de la cancion?
		JNE MUSIC_NOTE_OK                ;si no son iguales: saltar a MUSIC_NOTE_OK
		MOV SI,MUSIC_START               ;si: volver a la primera nota
		MOV MUSIC_POS,SI                 ;nota actual = SI
		MUSIC_NOTE_OK:
		MOV AH,00h                       ;AH = 00h: CX:DX = ticks desde la medianoche
		INT 1Ah                          ;DX = ticks del reloj ahora
		ADD DX,[SI+2]                    ;+ duracion de la nota (en ticks)
		MOV MUSIC_NOTE_END,DX            ;fin de la nota = DX
		RET                              ;volver a quien lo llamo
	START_MUSIC_NOTE ENDP

	UPDATE_MUSIC PROC NEAR               ;llamarlo seguido: cambia de nota cuando pasa su tiempo y la hace sonar
		PUSH AX                          ;guardar los registros (se llama desde muchos lugares)
		PUSH CX                          ;guardar CX en la pila
		PUSH DX                          ;guardar DX en la pila
		PUSH SI                          ;guardar SI en la pila
		CMP MUSIC_PLAYING,01h            ;hay cancion?
		JNE UPDATE_MUSIC_DONE            ;si no son iguales: saltar a UPDATE_MUSIC_DONE

;       Ya termino la nota?
		MOV AH,00h                       ;AH = 00h: CX:DX = ticks desde la medianoche
		INT 1Ah                          ;DX = ticks ahora
		MOV AX,MUSIC_NOTE_END            ;AX = fin de la nota
		SUB AX,DX                        ;AX = ticks que le faltan a la nota
		JG MUSIC_SAME_NOTE               ;todavia le falta
		ADD MUSIC_POS,04h                ;siguiente nota (cada nota son 2 DW = 4 bytes)
		CALL START_MUSIC_NOTE            ;empezar la nota
		MOV AX,0002h                     ;(acaba de empezar: le faltan varios ticks)
		MUSIC_SAME_NOTE:

;       Los efectos de sonido tienen prioridad: si hay uno sonando, la musica espera
		CMP SOUND_TIMER,00h              ;comparar tiempo del sonido con 0
		JNE UPDATE_MUSIC_DONE            ;si no son iguales: saltar a UPDATE_MUSIC_DONE
		CMP MUSIC_ON,01h                 ;la musica esta apagada con la tecla M?
		JNE MUSIC_SILENCE                ;si no son iguales: saltar a MUSIC_SILENCE
		CMP AX,0001h                     ;ultimo tick de la nota? (silencio cortito para separar las notas)
		JLE MUSIC_SILENCE                ;si es menor o igual: saltar a MUSIC_SILENCE
		MOV SI,MUSIC_POS                 ;SI = nota actual
		MOV AX,[SI]                      ;divisor de la nota
		CMP AX,NOTE_REST                 ;es un silencio?
		JE MUSIC_SILENCE                 ;si son iguales: saltar a MUSIC_SILENCE
		CMP AX,SPEAKER_DIVISOR           ;ya esta sonando esa nota?
		JE UPDATE_MUSIC_DONE             ;si son iguales: saltar a UPDATE_MUSIC_DONE
		CALL SET_SPEAKER_TONE            ;no: hacerla sonar
		JMP UPDATE_MUSIC_DONE            ;saltar a UPDATE_MUSIC_DONE

		MUSIC_SILENCE:
			CMP SPEAKER_DIVISOR,0000h    ;ya esta callado?
			JE UPDATE_MUSIC_DONE         ;si son iguales: saltar a UPDATE_MUSIC_DONE
			CALL SPEAKER_OFF             ;apagar el parlante

		UPDATE_MUSIC_DONE:
			POP SI                       ;recuperar SI de la pila
			POP DX                       ;recuperar DX de la pila
			POP CX                       ;recuperar CX de la pila
			POP AX                       ;recuperar AX de la pila
			RET                          ;volver a quien lo llamo
	UPDATE_MUSIC ENDP

	START_LEVEL_MUSIC PROC NEAR          ;la cancion del nivel CURRENT_LEVEL
		LEA SI,MUSIC_LEVEL1              ;SI = direccion de la cancion del nivel 1
		CMP CURRENT_LEVEL,01h            ;comparar nivel actual con 1
		JE LEVEL_MUSIC_CHOSEN            ;si son iguales: saltar a LEVEL_MUSIC_CHOSEN
		LEA SI,MUSIC_LEVEL2              ;SI = direccion de la cancion del nivel 2
		CMP CURRENT_LEVEL,02h            ;comparar nivel actual con 2
		JE LEVEL_MUSIC_CHOSEN            ;si son iguales: saltar a LEVEL_MUSIC_CHOSEN
		LEA SI,MUSIC_LEVEL3              ;SI = direccion de la cancion del nivel 3
		CMP CURRENT_LEVEL,03h            ;comparar nivel actual con 3
		JE LEVEL_MUSIC_CHOSEN            ;si son iguales: saltar a LEVEL_MUSIC_CHOSEN
		LEA SI,MUSIC_LEVEL4              ;SI = direccion de la cancion del nivel 4
		CMP CURRENT_LEVEL,04h            ;comparar nivel actual con 4
		JE LEVEL_MUSIC_CHOSEN            ;si son iguales: saltar a LEVEL_MUSIC_CHOSEN
		LEA SI,MUSIC_BOSS                ;nivel 5: el jefe
		LEVEL_MUSIC_CHOSEN:
		CALL PLAY_MUSIC                  ;empezar la cancion
		RET                              ;volver a quien lo llamo
	START_LEVEL_MUSIC ENDP

	TOGGLE_MUSIC PROC NEAR               ;tecla M: prender o apagar la musica
		XOR MUSIC_ON,01h                 ;1 -> 0 -> 1 ...
		CMP SOUND_TIMER,00h              ;si hay un efecto sonando, no tocar el parlante
		JNE TOGGLE_MUSIC_DONE            ;si no son iguales: saltar a TOGGLE_MUSIC_DONE
		CALL SPEAKER_OFF                 ;callar (si se prendio, UPDATE_MUSIC la vuelve a hacer sonar)
		TOGGLE_MUSIC_DONE:
			RET                          ;volver a quien lo llamo
	TOGGLE_MUSIC ENDP

	CLEAR_SCREEN PROC NEAR               ;borrar la pantalla volviendo a poner el modo de video
;           Poner en modo CGA
			MOV AH,00h                   ;Para cambiar el modo de video que quiero
			MOV AL,04h                   ;modo 04h: CGA 320x200, 4 colores (aqui se escribes el modo de video que deseas)
			INT 10h    					 ;ejecutar la configuracion
;           Elegir el color del fondo
			MOV AH,0Bh 					 ;Peticion para cambiar los colores 
			MOV BH,00h 					 ;el color de fondo 
			MOV BL,00h 					 ;negro como color de fondo
			INT 10h    					 ;ejecutar la configuracion
;           Elejir la paleta
			MOV AH,0Bh                   ;Peticion para cambiar los colores 
			MOV BH,01h                   ;la paleta de colores
			MOV BL,01h                   ;paleta 1: cian, magenta, blanco
			INT 10h                      ;ejecutar la configuracion

			RET                          ;volver a quien lo llamo

	CLEAR_SCREEN ENDP

	CONCLUDE_EXIT_GAME PROC NEAR         ;volver al modo texto

		CALL SPEAKER_OFF                 ;que no siga sonando fuera del juego

		MOV AH,00h                   ;configurar el modo de video
		MOV AL,03h                   ;modo 03h: texto de 80x25 a color (el normal de DOS)
		INT 10h    					 ;ejecutar la configuracion

		MOV AH,4Ch                   ;DOS: terminar el programa
		INT 21h                          ;DOS: terminar el programa

	CONCLUDE_EXIT_GAME ENDP

CODE ENDS                                ;fin del segmento de codigo
END MAIN                                 ;fin del programa (empieza en MAIN)