#ifndef GAME_H
#define GAME_H
#include <stdint.h>

#define SW1 0x01
#define SW2 0x02
#define SW3 0x04
#define LOST 0x08
#define BOX 0x10
#define POINTS1 100
#define POINTS2 300
#define POINTS3 500
#define LIVES 3
#define SECONDS 180
#define FILTER_MS 5
#define END_MS 5000
#define SERVO_HOLD_MS 1000u
#define SERVO_GAP_MS 500u
#define QUIT_MS 2000u

// These numeric values are part of the UART protocol.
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
#endif

