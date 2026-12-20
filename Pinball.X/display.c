// Send a complete snapshot every 100 ms so the PC can join mid-game.
#include <xc.h>
#include <stdio.h>
#include "game.h"

void display(void) {
    static char buf[128];
    static uint8_t pos;

    if (buf[pos]) {
        if (PIR1bits.TXIF)
            TXREG = buf[pos++];
        return;
    }
    if (!refresh)
        return;

    // Timer1 remains enabled during the snapshot.
    Game g;
    INTCONbits.GIEL = 0;
    g = game;
    refresh = 0;
    INTCONbits.GIEL = 1;

    pos = 0;
    sprintf(buf, "PB1,%u,%u,%u,%u,%u,%u,%u,%u,%lu,%lu,%u,%u,%u,%u,%u\r\nIO,%u,%u,%u,%u,%u\r\n",
            (unsigned)g.state, (unsigned)g.mode, (unsigned)g.ball,
            (unsigned)g.lives, (unsigned)g.seconds, (unsigned)g.event,
            (unsigned)g.record, (unsigned)g.count, (unsigned long)g.score,
            (unsigned long)g.best, (unsigned)g.quit, (unsigned)POINTS1,
            (unsigned)POINTS2, (unsigned)POINTS3, (unsigned)LIVES,
            (unsigned)g.axis, (unsigned)g.button, (unsigned)g.switches,
            (unsigned)g.stage, (unsigned)g.reason);
}

