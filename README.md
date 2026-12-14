# Arkanoid 8086

A Breakout-style **Arkanoid** game for the **Intel 8086**, written in assembly language. It runs in DOSBox with **CGA graphics** (320 × 200, 4 colors) and the **PC Speaker**.

Final Exam (50 %) of **Computer Architecture, 2026-2**. The game is assigned by the last digit of the student ID: **8 → Arkanoid**.

<table>
<tr>
<td align="center"><img src="menu.png" width="400" alt="Main menu"><br>Main menu</td>
<td align="center"><img src="level1.png" width="400" alt="Level 1"><br>Level 1: the letter D</td>
</tr>
<tr>
<td align="center"><img src="level3_bricks.png" width="400" alt="Level 3 with cracked bricks"><br>Level 3: bricks that need several hits</td>
<td align="center"><img src="joke.png" width="400" alt="Joke screen between levels"><br>An electronics joke between levels</td>
</tr>
<tr>
<td align="center"><img src="boss.png" width="400" alt="Final boss"><br>Level 5: the final boss</td>
<td align="center"><img src="game_over.png" width="400" alt="Game over"><br>Game over screen with the final score</td>
</tr>
</table>

---

## Based on the Pong tutorial

This project starts from the **"8086 Assembly – Pong"** tutorial series by **Programming Dimension**. That is why the source file is still called `PONG.ASM`. The game keeps Pong's paddle, ball and collisions, and reuses the techniques from the tutorial:

| From the tutorial | Where it is in this game |
|---|---|
| Video mode and drawing a pixel (`INT 10h`) | `CLEAR_SCREEN`, `DRAW_SQUARE`, `DRAW_BALL`, `DRAW_PADDLE` |
| Creating time with the system clock (`INT 21h`, function `2Ch`) | The main loop (`CHECK_TIME` in `MAIN`) |
| Moving the ball and collisions with the boundaries | `MOVE_BALL` |
| Restarting the ball position | `RESET_BALL_POSITION` |
| Keyboard input (`INT 16h`) | `MOVE_PADDLE` |
| Ball collision with the paddle | `MOVE_BALL` (paddle check) |
| Points, displaying and updating text | `DRAW_UI`, `UPDATE_SCORE_TEXT`, `PRINT_TEXT` |
| Game over screen and restart | `DRAW_GAME_OVER_MENU` |
| Main menu and exit program | `DRAW_MAIN_MENU`, `CONCLUDE_EXIT_GAME` |

---

## How to assemble and run

### What you need

- **DOSBox** 0.74 or newer.
- Nothing else: this repository already includes **MASM** (`MASM.EXE`) and **LINK** (`LINK.EXE`), the same tools used in the tutorial, and the compiled game (`PONG.EXE`).

Download the repository (**Code → Download ZIP**), unzip it, and use the folder that contains `PONG.ASM` in the `mount` command below (for example `C:\8086`).

### Commands (inside DOSBox)

```
mount c C:\8086
c:
masm /a pong.asm
link pong
pong
```

| Command | What it does |
|---|---|
| `mount c C:\8086` | Makes your folder the `C:` drive inside DOSBox (use your own folder) |
| `masm /a pong.asm` | Assembles the code and creates `PONG.OBJ`. MASM asks for the names of other files: press **Enter** to accept each default |
| `link pong` | Links `PONG.OBJ` and creates `PONG.EXE`. Press **Enter** for each question as well |
| `pong` | Runs the game |

Tip: you can add a `;` at the end (`masm /a pong.asm;` and `link pong;`) so MASM and LINK do not ask any questions.

To play without assembling, just run the included `PONG.EXE`: type `pong` after `c:`.

### Emulator settings

The default DOSBox settings work: the PC Speaker is on and `cycles=auto`.

| Keys in DOSBox | What they do |
|---|---|
| **Ctrl+F12** / **Ctrl+F11** | Faster / slower emulation, if the game feels slow or choppy |
| **Ctrl+F10** | Captures or releases the mouse (click inside the window to use it in the game) |
| **Alt+Enter** | Full screen on / off |

---

## Controls

| Where | Keys | Action |
|---|---|---|
| Menu | **↑ ↓** + **Enter**, or **S** / **E** | Start game / exit |
| Game | **A** / **D**, or the **mouse** | Move the paddle |
| Game | **Space** or **left click** | Launch the ball (or shoot, with the bullet power-up) |
| Game | **P** or **Esc** | Pause |
| Game | **M** | Music on / off |
| Pause | **P** or **Esc** / **Q** / **M** | Continue / back to the menu / music on or off |
| Between levels | **Space** | Next level |
| Game over | **R** / **E** | Play again / back to the menu |

---

## How to play

Break all the blocks you can break to finish each level. The ball starts on the paddle and you launch it with Space. You have **3 lives**, shown as hearts at the top: if the ball falls, you lose one.

### Levels

The first four levels spell **D A N I**, one letter each. Level 5 is the **final boss**.

| Block | Color | Behavior | Points |
|---|---|---|---|
| Normal | Cyan | Breaks with one hit | 10 |
| Unbreakable | Gray | Never breaks | — |
| Brick | Magenta | Needs as many hits as the level number (2, 3 or 4). Each hit adds a crack | 5 per crack, 10 when it breaks |

### Power-ups

Power-ups fall as small capsules. Catch them with the paddle.

| Capsule | When it falls | Effect |
|---|---|---|
| Sword | After the 4th block you break in a level | The ball gets spikes and breaks 2 blocks with each hit |
| Heart | When only 3 breakable blocks are left (not in level 1) | One extra life |
| Bullet | Level 5, every few seconds | The paddle gets cannons: Space or click fires 2 bullets |

### The final boss: the integrated circuit

- Its weak point is the **window with the eyes**. It needs **8 hits**, shown in the health bar, and each hit gives **100 points**.
- When it gets hit, the chip changes colors for a moment.
- The chip shoots **lightning bolts**. If one touches your paddle, you lose a life.
- When it is defeated, its eyes turn off, it changes colors and disappears, and the victory screen shows your score.

---

## Modifications from Pong

**Required by the assignment:**

- The second paddle is replaced by a **grid of destructible blocks**: 8 rows × 11 columns, with 4 to 7 rows used in each level.
- A **lives system with 3 lives**.
- **Power-ups** (recommended): this game has three.

**Extra features:**

- **5 levels**: D, A, N, I and a final boss, with unbreakable blocks and multi-hit bricks.
- **Final boss**: an integrated circuit with angry eyes, a health bar, a weak point, lightning bolts and a defeat animation.
- **Bounce angle**: the ball leaves the paddle at a different angle depending on where it hits.
- **Mouse control** (`INT 33h`), in addition to the keyboard.
- **Pause screen**, with options to continue, turn the music off or go back to the menu.
- **Sound**: 8 sound effects (wall, paddle, block, life lost, power-up, shot, boss hit and lightning bolt), plus **background music** for the menu, each level, the boss and the victory.
- **Animated menu**: starry background, title typed letter by letter, blinking motto and drawn keys.
- **Electronics jokes** between levels, with pixel-art drawings (LED, capacitor, resistor).
- **Starry background** in every level.
- **Big pixel letters** copied from the BIOS font, and faces for the game over and victory screens.
- **HUD** with the score, the level, hearts for the lives and the boss health bar.

---

## Technical details

| Topic | How it is done |
|---|---|
| Graphics | CGA mode `04h` (320 × 200), palette 1: black, cyan, magenta and light gray. Every pixel is drawn with `INT 10h`, function `0Ch` |
| Timing | The main loop waits until the hundredths of a second (`INT 21h`, function `2Ch`) change, about 18 frames per second. Each frame: erase, move, draw |
| Keyboard | `INT 16h`: function `01h` checks for a key, function `00h` reads it |
| Mouse | `INT 33h`: functions `0`, `7` and `3` |
| Sound | Channel 2 of the **8253 timer**: `0B6h` to port `43h`, then the divisor to port `42h`, and the speaker is turned on with port `61h`. Divisor = 1,193,180 / frequency. Each sound lasts a number of frames, so the game never stops |
| Music | Notes defined with `EQU` (for example `NOTE_A4 EQU 0A98h` = 440 Hz); the music advances with the BIOS clock (`INT 1Ah`), and sound effects have priority |
| Drawings | Stored as text in the data segment: each character is one pixel (`.` = empty, `0`–`3` = color) |
| Big letters | Read from the BIOS 8 × 8 font at `F000:FA6E` and scaled |
| Collisions | Rectangle overlap. The previous ball position tells whether a block was hit from the side or from above/below |
| Random numbers | Linear congruential generator: `seed = seed × 25173 + 13849` |
| Memory | Stack: 256 bytes. Data segment: 7,207 bytes. Code: 111 procedures |

### Main procedures

| Procedure | What it does |
|---|---|
| `MAIN` | Sets up DS, the video mode and the mouse, then runs the main loop |
| `MOVE_BALL` | Moves the ball, bounces on the walls and ceiling with `NEG`, checks the paddle and the floor |
| `MOVE_PADDLE` | Reads the keyboard |
| `CHECK_BRICKS` → `HIT_BRICK` → `DAMAGE_BRICK` → `BREAK_ONE_BRICK` | Block collisions: which side was hit, cracks, breaking, points and power-ups |
| `LOSE_LIFE` | Takes away a life; at zero, the game ends |
| `START_LEVEL`, `LOAD_LEVEL` | Start a level: copy it from `LEVELS` into `BRICKS` and draw it |
| `UPDATE_BOSS` | The boss: flashing, power-ups, lightning bolts and collisions |
| `DRAW_SQUARE`, `DRAW_BITMAP` | Basic drawing: rectangles and pictures, pixel by pixel |
| `PLAY_SOUND`, `SET_SPEAKER_TONE`, `UPDATE_MUSIC` | Sound effects and music |
| `DRAW_MAIN_MENU`, `SHOW_LEVEL_JOKE`, `PAUSE_GAME`, `DRAW_GAME_OVER_MENU` | The screens |

Every instruction in `PONG.ASM` has a comment. The comments are written in Spanish.

---

## Challenges

- **Short jumps.** On the 8086, conditional jumps (`JE`, `JL`…) can only reach 127 bytes, so some procedures had to be reorganized as they grew.
- **Erasing without breaking the background.** Painting the ball black also erased the stars, so `REDRAW_BACKGROUND` paints them again.
- **Which side was hit.** The previous position of the ball decides whether it bounces in X or in Y. When the ball touches two blocks at once, it bounces only once, using flags.
- **Stack size.** With many nested calls, 64 bytes of stack were not enough, so it was increased to 256 bytes.
- **Sound without freezing the game.** Each sound lasts a number of frames instead of waiting, and the music pauses while an effect plays.

---

## Files

| File | Contents |
|---|---|
| `PONG.ASM` | The complete source code of the game |
| `PONG.EXE` | The compiled game |
| `PONG.OBJ` | Object file created by MASM (LINK uses it to make `PONG.EXE`) |
| `MASM.EXE`, `LINK.EXE` | Assembler and linker used to build the game |
| `TASM.EXE`, `TD.EXE`, `DEBUG.EXE`, `EDIT.COM`, `EXE2BIN.EXE`, `BIN2HEX.EXE` | Other DOS tools from the tutorial workspace |
| `menu.png`, `level1.png`, `level3_bricks.png`, `joke.png`, `boss.png`, `game_over.png` | Screenshots used in this README |
| `README.md` | This file |

---

## Credits

- Pong tutorial: **"8086 Assembly – Pong"** by **Programming Dimension** (YouTube).
- Course: Computer Architecture, 2026-2.
