// PIC18F4520 hardware setup and 1 ms interrupt handler.
#include <xc.h>
#include "game.h"

// Use the internal oscillator and start PORTB in digital mode.
#pragma config OSC=INTIO67, FCMEN=OFF, IESO=OFF
#pragma config WDT=OFF, LVP=OFF, PBADEN=OFF, XINST=OFF, MCLRE=ON

// Timer1 runs at 1 MHz (8 MHz / 4 / 2). RD16 latches both bytes
// when TMR1L is written. The two pulses share one 20 ms frame.
#define SERVO_FRAME_US  20000u
#define SERVO_LEFT_US     500u
#define SERVO_CENTER_US  1450u
#define SERVO_RIGHT_US   2400u

enum { IDLE, FIRST_HOLD, GAP, SECOND_HOLD };
static volatile uint8_t motion;

// Start only from the game state machine. A busy feeder cannot queue a ball.
static uint16_t remaining;
static uint16_t settling;
static volatile uint8_t pulses_enabled;

static void start_motion(uint8_t first_step) {
    if (motion == IDLE) {
        remaining = SERVO_HOLD_MS;
        motion = first_step;
        settling = 0;
        pulses_enabled = 1;
    }
}

// Prime the staging slot once during countdown. RC1 stays at closed center.
// Starting at the final phase opens RC2 for one hold, then returns it to center.
void servo_prime(void) {
    start_motion(SECOND_HOLD);
}

void servo_start(void) {
    start_motion(FIRST_HOLD);
}

void servo_stop(void) {
    if (pulses_enabled)
        settling = 400;
    motion = IDLE;
    remaining = 0;
}

// Return true for the single tick on which the sequence finishes.
uint8_t servo_tick(void) {
    if (motion == IDLE) {
        if (settling && --settling == 0)
            pulses_enabled = 0;
        return 0;
    }
    if (--remaining != 0)
        return 0;

    switch (motion) {
        case FIRST_HOLD:
            motion = GAP;
            remaining = SERVO_GAP_MS;
            break;
        case GAP:
            motion = SECOND_HOLD;
            remaining = SERVO_HOLD_MS;
            break;
        default:
            servo_stop();
            return 1;
    }
    return 0;
}
static void timer1_after(uint16_t us) {
    uint16_t preload = (uint16_t)(0u - us);
    TMR1H = (uint8_t)(preload >> 8);
    TMR1L = (uint8_t)preload;
}

// The high-priority interrupt can preempt the game tick and UART snapshot.
// Latch the motion once per frame so a change cannot split a pulse pair.
void __interrupt(high_priority) servo_interrupt(void) {
    static uint8_t phase;
    static uint16_t second_us, rest_us;

    PIR1bits.TMR1IF = 0;
    if (phase == 0) {
        // No pulse train on boot. Stop only between complete frames.
        if (!pulses_enabled) {
            LATCbits.LATC1 = 0;
            LATCbits.LATC2 = 0;
            timer1_after(SERVO_FRAME_US);
            return;
        }
        uint8_t step = motion;
        uint16_t first_us = step == FIRST_HOLD ? SERVO_LEFT_US : SERVO_CENTER_US;
        second_us = step == SECOND_HOLD ? SERVO_RIGHT_US : SERVO_CENTER_US;
        rest_us = SERVO_FRAME_US - first_us - second_us;

        phase = 1;
        LATCbits.LATC1 = 1;
        timer1_after(first_us);
    } else if (phase == 1) {
        LATCbits.LATC1 = 0;
        phase = 2;
        LATCbits.LATC2 = 1;
        timer1_after(second_us);
    } else {
        LATCbits.LATC2 = 0;
        phase = 0;
        timer1_after(rest_us);
    }
}

void __interrupt(low_priority) interrupt_handler(void) {
    if (PIR1bits.TMR2IF) {
        PIR1bits.TMR2IF = 0;

        // Read the previous left-aligned AN0 result and begin the next sample.
        uint8_t x = ADRESH;
        ADCON0bits.GO = 1;
        uint8_t inputs = PORTB;  // RB5 is the active-low joystick button.
        tick(inputs, x, !(inputs & 0x20u));
    }
}

void main(void) {
    // Select the 8 MHz internal clock.
    OSCCON = 0x72;

    // Use digital inputs with active-low switches and PORTB weak pull-ups.
    ADCON1 = 0x0E;  // Only AN0 is analog.
    CMCON = 0x07;
    TRISAbits.TRISA0 = 1;  // Joystick VRx
    ADCON2 = 0x15;         // Left justified, 4 TAD acquisition, Fosc/16
    ADCON0 = 0x03;
    TRISB = 0xFF;  // RB0-RB4: ball switches. RB5: joystick SW.
    INTCON2bits.RBPU = 0;

    // RC6 is TX and RC7 is RX. The EUSART controls both pins.
    TRISCbits.TRISC6 = 1;
    TRISCbits.TRISC7 = 1;

    // Asynchronous 8N1, BRG16 and BRGH enabled. 8 MHz / (4 * 208) = 9615 baud.
    BAUDCONbits.BRG16 = 1;
    SPBRGH = 0;
    SPBRG = 207;
    TXSTA = 0x24;
    RCSTA = 0x80;  // Transmit only. All commands come from the joystick.

    // RC1 and RC2 drive the two servo signal inputs.
    LATCbits.LATC1 = 0;
    LATCbits.LATC2 = 0;
    TRISCbits.TRISC1 = 0;
    TRISCbits.TRISC2 = 0;

    RCONbits.IPEN = 1;
    T1CON = 0x90;  // RD16, internal clock, 1:2 prescaler, initially off.
    // First overflow after 1000 us (65536 - 1000 = 0xFC18).
    TMR1H = 0xFC;
    TMR1L = 0x18;
    PIR1bits.TMR1IF = 0;
    IPR1bits.TMR1IP = 1;
    PIE1bits.TMR1IE = 1;

    // Timer2 keeps the original 1 ms game clock at low priority.
    IPR1bits.TMR2IP = 0;
    TMR2 = 0;
    PR2 = 124;
    PIR1bits.TMR2IF = 0;
    PIE1bits.TMR2IE = 1;
    INTCONbits.GIEL = 1;
    INTCONbits.GIEH = 1;
    T1CONbits.TMR1ON = 1;

    // Prescaler 16, postscaler 1. (124 + 1) * 16 / 2 MHz = 1 ms.
    T2CON = 0x07;

    // Keep UART formatting and transmission outside the interrupt handler.
    for (;;)
        display();
}

// Power-up and brown-out settings. Leave code and write protection disabled.
#pragma config PWRT=ON, BOREN=ON, BORV=3
#pragma config CP0=OFF, CP1=OFF, CP2=OFF, CP3=OFF, CPB=OFF, CPD=OFF
#pragma config WRT0=OFF, WRT1=OFF, WRT2=OFF, WRT3=OFF, WRTC=OFF, WRTB=OFF, WRTD=OFF
#pragma config EBTR0=OFF, EBTR1=OFF, EBTR2=OFF, EBTR3=OFF, EBTRB=OFF




