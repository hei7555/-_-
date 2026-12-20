// Switch filtering, ball tracking and game rules.
#include "game.h"
volatile Game game = { MENU, CLASSIC };
volatile uint8_t refresh = 1;

// RAM high scores use indexes 1 and 2. Index 0 is unused.
static uint32_t records[3];

// Elapsed counts milliseconds in the current timed phase.
static uint16_t elapsed;

// Each bit in down represents a stable press. Each pin has its own counter.
static uint8_t down, debounce[8];

// Return only newly confirmed presses, corresponding to falling edges on PORTB.
static uint8_t scan(uint8_t raw) {
    uint8_t edges = 0, bit = 1;
    for (uint8_t i = 0; i < 5; i++, bit <<= 1) {
        // A sample matching the stable state cancels the pending change.
        if (!((raw ^ down) & bit))
            debounce[i] = 0;
        else if (++debounce[i] >= (i >= 3 ? 12 : FILTER_MS)) {
            debounce[i] = 0;

            // Accept both transitions, but report only a transition to pressed.
            down ^= bit;
            edges |= down & bit;
        }
    }
    return edges;
}


static uint16_t held;
static uint8_t axis_ms, direction;
static uint16_t press_ms;
// 0: neutral at boot, 1: choose, 2: return, 3: ready, 4: confirming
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

// The only path to countdown is neutral -> deliberate deflection ->
// neutral -> debounced click and release. A stuck switch cannot start play.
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

// Reason codes are sent to the PC for hardware troubleshooting.
static void feed(uint8_t reason) {
    game.reason = reason;
    game.ball = FEEDING;
    servo_start();
}
// Run one step every millisecond. No delays or UART writes in this routine.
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
        game.seconds = SECONDS;
        if (confirmed) {
            game.score = 0;
            game.lives = LIVES;
            game.seconds = SECONDS;
            game.event = game.record = game.quit = 0;
            game.ball = READY;
            game.count = 3;
            elapsed = 0;
            game.reason = 0;
            game.state = COUNTDOWN;
            servo_prime();  // Only on entry, never on a drain or collection.
        }
        return;
    }

    if (game.state == GAME_OVER) {
        if (++elapsed >= END_MS) {
            game.state = MENU;
            reset_menu();
            axis_ms = 0;
        } else if (elapsed % 1000u == 0) {
            game.count--;
        }
        return;
    }

    // Only a new, sustained press can quit.
    if (stable && ++held >= QUIT_MS) {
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

    // Expiration takes precedence over new feeds and cancels pending motion.
    if (game.mode == TIME_ATTACK && ++elapsed == 1000) {
        elapsed = 0;
        if (--game.seconds == 0) {
            finish();
            return;
        }
    }

    // Consume edges throughout the feed. A held switch cannot retrigger.
    if (game.ball == FEEDING) {
        if (done)
            game.ball = PLAYING;
        return;
    }
    if (game.ball == RETURNING) {
        if (hit & BOX)
            feed(3);
        return;
    }

    // A scored ball waits for the box. A drain starts one feed immediately.
    if (hit & SW1) {
        game.score += POINTS1;
        game.event = 1;
    } else if (hit & SW2) {
        game.score += POINTS2;
        game.event = 2;
    } else if (hit & SW3) {
        game.score += POINTS3;
        game.event = 3;
    } else if (hit & LOST) {
        game.event = 4;
        if (game.mode == CLASSIC && --game.lives == 0)
            finish();
        else
            feed(2);
        return;
    } else {
        // A box edge alone cannot authorize another ball without a score.
        return;
    }

    if (hit & BOX)
        feed(3);
    else
        game.ball = RETURNING;
}


