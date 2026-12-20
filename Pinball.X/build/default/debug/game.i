# 1 "game.c"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 285 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include/language_support.h" 1 3
# 2 "<built-in>" 2
# 1 "game.c" 2

# 1 "./game.h" 1


# 1 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include\\c99/stdint.h" 1 3



# 1 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include\\c99/musl_xc8.h" 1 3
# 5 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include\\c99/stdint.h" 2 3
# 26 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include\\c99/stdint.h" 3
# 1 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include\\c99/bits/alltypes.h" 1 3
# 133 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include\\c99/bits/alltypes.h" 3
typedef unsigned __int24 uintptr_t;
# 148 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include\\c99/bits/alltypes.h" 3
typedef __int24 intptr_t;
# 164 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include\\c99/bits/alltypes.h" 3
typedef signed char int8_t;




typedef short int16_t;




typedef __int24 int24_t;




typedef long int32_t;





typedef long long int64_t;
# 194 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include\\c99/bits/alltypes.h" 3
typedef long long intmax_t;





typedef unsigned char uint8_t;




typedef unsigned short uint16_t;




typedef __uint24 uint24_t;




typedef unsigned long uint32_t;





typedef unsigned long long uint64_t;
# 235 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include\\c99/bits/alltypes.h" 3
typedef unsigned long long uintmax_t;
# 27 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include\\c99/stdint.h" 2 3

typedef int8_t int_fast8_t;

typedef int64_t int_fast64_t;


typedef int8_t int_least8_t;
typedef int16_t int_least16_t;

typedef int24_t int_least24_t;
typedef int24_t int_fast24_t;

typedef int32_t int_least32_t;

typedef int64_t int_least64_t;


typedef uint8_t uint_fast8_t;

typedef uint64_t uint_fast64_t;


typedef uint8_t uint_least8_t;
typedef uint16_t uint_least16_t;

typedef uint24_t uint_least24_t;
typedef uint24_t uint_fast24_t;

typedef uint32_t uint_least32_t;

typedef uint64_t uint_least64_t;
# 148 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include\\c99/stdint.h" 3
# 1 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include\\c99/bits/stdint.h" 1 3
typedef int16_t int_fast16_t;
typedef int32_t int_fast32_t;
typedef uint16_t uint_fast16_t;
typedef uint32_t uint_fast32_t;
# 149 "C:\\Program Files\\Microchip\\xc8\\v3.00\\pic\\include\\c99/stdint.h" 2 3
# 4 "./game.h" 2
# 22 "./game.h"
enum { MENU, CLASSIC, TIME_ATTACK, GAME_OVER, COUNTDOWN };
enum { READY, PLAYING, RETURNING, FEEDING };
typedef struct {
    uint8_t state, mode, ball, lives, event, record, count, quit;
    uint8_t axis, button, switches, stage, reason;
    uint16_t seconds;
    uint32_t score, best;
} Game;

extern volatile Game game;
extern volatile uint8_t refresh;
void servo_prime(void);
void servo_start(void);
uint8_t servo_tick(void);
void servo_stop(void);
void tick(uint8_t port, uint8_t x, uint8_t button);
void display(void);
# 3 "game.c" 2
volatile Game game = { MENU, CLASSIC };
volatile uint8_t refresh = 1;


static uint32_t records[3];


static uint16_t elapsed;


static uint8_t down, debounce[8];


static uint8_t scan(uint8_t raw) {
    uint8_t edges = 0, bit = 1;
    for (uint8_t i = 0; i < 5; i++, bit <<= 1) {

        if (!((raw ^ down) & bit))
            debounce[i] = 0;
        else if (++debounce[i] >= (i >= 3 ? 12 : 5)) {
            debounce[i] = 0;


            down ^= bit;
            edges |= down & bit;
        }
    }
    return edges;
}


static uint16_t held;
static uint8_t axis_ms, direction;
static uint16_t press_ms;

static void reset_menu(void) {
    axis_ms = direction = 0;
    press_ms = 0;
    game.stage = 0;
}

static void finish(void) {
    servo_stop();
    game.record = game.score > game.best;
    if (game.record)
        records[game.mode] = game.best = game.score;
    game.state = GAME_OVER;
    game.count = 5;
    elapsed = 0;
}



static uint8_t confirm_mode(uint8_t x, uint8_t button, uint8_t pressed) {
    uint8_t neutral = x >= 90 && x <= 166;
    uint8_t side = x < 68 ? CLASSIC : (x > 188 ? TIME_ATTACK : 0);

    if (game.stage == 4) {
        if (!neutral || ++press_ms > 1500) {
            reset_menu();
        } else if (!button) {
            if (press_ms >= 60)
                return 1;
            game.stage = 3;
        }
        return 0;
    }
    if (button) {
        if (game.stage == 3 && pressed && neutral) {
            game.stage = 4;
            press_ms = 0;
        } else {
            reset_menu();
        }
        return 0;
    }
    if (game.stage == 0 || game.stage == 2) {
        if (!neutral)
            axis_ms = 0;
        else if (++axis_ms >= 150) {
            game.stage++;
            axis_ms = 0;
        }
        return 0;
    }
    if (!side || side != direction) {
        direction = side;
        axis_ms = 0;
    } else if (++axis_ms >= 80) {
        game.mode = side;
        game.stage = 2;
        axis_ms = 0;
    }
    return 0;
}


static void feed(uint8_t reason) {
    game.reason = reason;
    game.ball = FEEDING;
    servo_start();
}

void tick(uint8_t port, uint8_t x, uint8_t button) {
    static uint8_t period, stable, bounce;
    uint8_t hit = scan((uint8_t)~port);
    uint8_t pressed = 0;
    uint8_t done = servo_tick();

    if (++period == 100) {
        period = 0;
        refresh = 1;
    }
    game.axis = x;
    game.button = button;
    game.switches = down;
    if (button == stable) {
        bounce = 0;
    } else if (++bounce >= 40) {
        stable = button;
        bounce = 0;
        pressed = stable;
    }
    if (!stable) {
        held = 0;
    }

    if (game.state == MENU) {
        uint8_t confirmed = confirm_mode(x, stable, pressed);
        game.best = records[game.mode];
        game.seconds = 180;
        if (confirmed) {
            game.score = 0;
            game.lives = 3;
            game.seconds = 180;
            game.event = game.record = game.quit = 0;
            game.ball = READY;
            game.count = 3;
            elapsed = 0;
            game.reason = 0;
            game.state = COUNTDOWN;
            servo_prime();
        }
        return;
    }

    if (game.state == GAME_OVER) {
        if (++elapsed >= 5000) {
            game.state = MENU;
            reset_menu();
            axis_ms = 0;
        } else if (elapsed % 1000u == 0) {
            game.count--;
        }
        return;
    }


    if (stable && ++held >= 2000u) {
        game.quit = 1;
        finish();
        return;
    }

    if (game.state == COUNTDOWN) {
        if (++elapsed == 1000) {
            elapsed = 0;
            if (--game.count == 0) {
                game.state = game.mode;
                feed(1);
            }
        }
        return;
    }


    if (game.mode == TIME_ATTACK && ++elapsed == 1000) {
        elapsed = 0;
        if (--game.seconds == 0) {
            finish();
            return;
        }
    }


    if (game.ball == FEEDING) {
        if (done)
            game.ball = PLAYING;
        return;
    }
    if (game.ball == RETURNING) {
        if (hit & 0x10)
            feed(3);
        return;
    }


    if (hit & 0x01) {
        game.score += 100;
        game.event = 1;
    } else if (hit & 0x02) {
        game.score += 300;
        game.event = 2;
    } else if (hit & 0x04) {
        game.score += 500;
        game.event = 3;
    } else if (hit & 0x08) {
        game.event = 4;
        if (game.mode == CLASSIC && --game.lives == 0)
            finish();
        else
            feed(2);
        return;
    } else {

        return;
    }

    if (hit & 0x10)
        feed(3);
    else
        game.ball = RETURNING;
}
