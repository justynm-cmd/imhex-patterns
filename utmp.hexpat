// Linux utmp / wtmp / btmp (64-bit glibc)
// One 384-byte (0x180) record per login event

import std.mem;
import type.time;

enum UtType : s16 {
    EMPTY = 0, RUN_LVL = 1, BOOT_TIME = 2, NEW_TIME = 3, OLD_TIME = 4,
    INIT_PROCESS = 5, LOGIN_PROCESS = 6, USER_PROCESS = 7,
    DEAD_PROCESS = 8, ACCOUNTING = 9
};

struct Utmp {
    UtType type;
    padding[2];
    s32 pid;
    char line[32];
    char id[4];
    char user[32];
    char host[256];
    s16 term;
    s16 exit;
    s32 session;
    type::time32_t time;
    s32 usec;
    u8 addr[16];
    padding[20];
};

Utmp records[while(!std::mem::eof())] @ 0x00;
