/* Un MSX2 minimo para ejecutar Hole in One Special: Z80 por ciclos, cuatro ranuras (BIOS 0, cartucho ASCII 16 KB 1, RAM 3),
   V9938 en SCREEN 8 con la duracion de las ordenes y la interrupcion de linea, y registro de lo que se escribe al PSG.
   La BIOS no esta: sus entradas se atrapan por direccion, y una que no conozca para la maquina y lo dice (desconocida). Lo usa
   tools/special_run.py con ctypes. */
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
typedef uint8_t u8; typedef uint16_t u16; typedef uint32_t u32; typedef int64_t i64;
#define EXP __declspec(dllexport)
#define CICLOS_LINEA 228
#define LINEAS 262
EXP u8 ram[65536], rom[131072], vram[131072], vr[64], pal[16][3], psg[16], teclas[16];
EXP int stick[3], boton[5], con_fm = 0, con_v9958 = 0, con_disco = 0;
EXP u8 disco[1024];
EXP int banco[4];
EXP u8 cola[256]; EXP int n_cola = 0;                 /* las teclas que dara CHGET */
static int fh = 0, linea_ant = -1; static u8 azar_r = 0;
EXP i64 reloj, cuadro;
EXP u32 sonido[1 << 20]; EXP int n_sonido;          /* cuadro << 16 | chip << 15.. : ver apunta() */
EXP u32 sonido_t[1 << 20];
EXP int paradas[64], n_paradas, parado, desconocida = -1;
EXP u8 fue[65536];                                   /* RAM ejecutada */
EXP struct { u16 pc, sp, ix, iy; u8 a, f, b, c, d, e, h, l; u8 a2, f2, b2, c2, d2, e2, h2, l2; u8 iff, im, halt, r; } z;
static u8 a8 = 0, psgr, fmr, opr;
static u8 med, hay_med, palm, hay_palm; static u32 vdir; static u8 vf; static i64 libre;
static int hm, hx, hy, hnx, hny, hi_, hix, hiy;      /* HMMC / LMMC en marcha */

static void apunta(int chip, int reg, int v) {
    if (n_sonido < (1 << 20)) { sonido_t[n_sonido] = (u32)reloj; sonido[n_sonido++] = chip << 16 | reg << 8 | v; }
}
static int pag(u16 d) { return a8 >> (d >> 14) * 2 & 3; }
static u8 lee_r(int s, u16 d) {
    s &= 3;
    if (s == 3) return ram[d];
    if (s == 1 && d >= 0x4000 && d < 0xC000) return rom[(banco[(d - 0x4000) >> 14] & 7) * 0x4000 + (d & 0x3FFF)];
    if (s == 2 && con_fm && d >= 0x4018 && d < 0x4020) return "APRLOPLL"[d - 0x4018];
    if (s == 0 && (d == 6 || d == 7)) return 0x98;
    return 0xFF;
}
static void pon_r(int s, u16 d, u8 v) {
    s &= 3;
    if (s == 3) ram[d] = v;
    else if (s == 1 && d >= 0x6000 && d < 0x8000) { if (!(d & 0x800)) banco[(d - 0x6000) >> 12] = v & 7; }
}
static u8 rd(u16 d) { return lee_r(pag(d), d); }
static void wr(u16 d, u8 v) { pon_r(pag(d), d, v); }
static u16 rd16(u16 d) { return rd(d) | rd(d + 1) << 8; }
static void wr16(u16 d, u16 v) { wr(d, v); wr(d + 1, v >> 8); }

/* ---------------------------------------------------------------- V9938 */
static int R2(int a) { return vr[a] | vr[a + 1] << 8; }
static u8 punto(int x, int y) { return vram[(y & 511) * 256 + (x & 255)]; }
static void ponp(int x, int y, u8 c, int op) {
    if ((op & 8) && !c) return;
    u8 *p = &vram[(y & 511) * 256 + (x & 255)];
    switch (op & 7) { case 1: c &= *p; break; case 2: c |= *p; break; case 3: c ^= *p; break; case 4: c = ~c; }
    *p = c;
}
static void hbyte(u8 v) {
    int j = hi_ / hnx, k = hi_ % hnx;
    if (hm == 0xF) vram[((hy + hiy * j) & 511) * 256 + ((hx + hix * k) & 255)] = v; else ponp(hx + hix * k, hy + hiy * j, v, vr[46] & 15);
    if (++hi_ >= hnx * hny) hm = 0;
}
static void orden(u8 v) {
    int cmd = v >> 4, op = v & 15, sx = R2(32) & 511, sy = R2(34) & 1023, dx = R2(36) & 511, dy = R2(38) & 1023;
    int nx = R2(40) & 511, ny = R2(42) & 1023, ix = vr[45] & 4 ? -1 : 1, iy = vr[45] & 8 ? -1 : 1, i, j; double t = 0;
    if (!nx) nx = 512; if (!ny) ny = 1024;
    int tope = ix > 0 ? 256 - (dx & 255) : (dx & 255) + 1;
    if (cmd >= 8 && nx > tope) nx = tope;
    if (cmd == 9 || cmd == 13) { tope = ix > 0 ? 256 - (sx & 255) : (sx & 255) + 1; if (nx > tope) nx = tope; }
    hm = 0;
    switch (cmd) {
    case 13: for (j = 0; j < ny; j++) for (i = 0; i < nx; i++) ponp(dx + ix * i, dy + iy * j, punto(sx + ix * i, sy + iy * j), 0); t = nx * ny * 14.0; break;
    case 12: for (j = 0; j < ny; j++) for (i = 0; i < nx; i++) ponp(dx + ix * i, dy + iy * j, vr[44], 0); t = nx * ny * 8.5; break;
    case 9: for (j = 0; j < ny; j++) for (i = 0; i < nx; i++) ponp(dx + ix * i, dy + iy * j, punto(sx + ix * i, sy + iy * j), op); t = nx * ny * 20.0; break;
    case 8: for (j = 0; j < ny; j++) for (i = 0; i < nx; i++) ponp(dx + ix * i, dy + iy * j, vr[44], op); t = nx * ny * 15.0; break;
    case 5: ponp(dx, dy, vr[44], op); t = 60; break;
    case 15: hm = cmd; hx = dx; hy = dy; hnx = nx; hny = ny; hi_ = 0; hix = ix; hiy = iy; hbyte(vr[44]); break;
    case 0: break;
    default: desconocida = 0x10000 | v;
    }
    libre = reloj + (i64)t;
}
static void vreg(int n, u8 v) { vr[n] = v; if (n == 44 && hm) hbyte(v); else if (n == 46) orden(v); }
static void sale(u8 p, u8 v) {
    switch (p) {
    case 0x98: hay_med = 0; vram[vdir & 0x1FFFF] = v; vdir++; if (!(vdir & 0x3FFF)) vr[14] = (vr[14] + 1) & 7; break;
    case 0x99: if (!hay_med) { med = v; hay_med = 1; break; } hay_med = 0;
               if (v & 0x80) vreg(v & 63, med); else vdir = (vr[14] & 7) << 14 | (v & 63) << 8 | med; break;
    case 0x9A: if (!hay_palm) { palm = v; hay_palm = 1; break; } hay_palm = 0;
               { u8 *q = pal[vr[16] & 15]; q[0] = palm >> 4 & 7; q[1] = v & 7; q[2] = palm & 7; vr[16] = (vr[16] + 1) & 15; } break;
    case 0x9B: { int n = vr[17] & 63; if (!(vr[17] & 0x80)) vr[17] = (vr[17] & 0xC0) | ((n + 1) & 63); if (n != 17) vreg(n, v); } break;
    case 0xA0: psgr = v & 15; break;
    case 0xA1: psg[psgr] = v; apunta(0, psgr, v); break;
    case 0xA8: a8 = v; break;
    case 0xC0: opr = v; break;
    case 0xC1: apunta(2, opr, v); break;
    case 0x7C: fmr = v; break;
    case 0x7D: apunta(1, fmr, v); break;
    }
}
static u8 entra(u8 p) {
    u8 v;
    switch (p) {
    case 0x98: hay_med = 0; v = vram[vdir & 0x1FFFF]; vdir++; return v;
    case 0x99: hay_med = 0; switch (vr[15] & 15) {
        case 0: v = vf; vf = 0; return v;
        case 1: v = fh; fh = 0; return v;
        case 2: { int l = (int)(reloj % (CICLOS_LINEA * LINEAS) / CICLOS_LINEA), h = (int)(reloj % CICLOS_LINEA);
                  return 0x0C | (hm ? 0x80 : 0) | (l < LINEAS - 212 ? 0x40 : 0) | (h > 170 ? 0x20 : 0) | (hm || reloj < libre ? 1 : 0); }
        default: return 0; }
    case 0xA2: return psg[psgr];
    case 0xA8: return a8;
    }
    return 0xFF;
}

/* ---------------------------------------------------------------- Z80 */
#define SF 128
#define ZF 64
#define YF 32
#define HF 16
#define XF 8
#define PF 4
#define NF 2
#define CF 1
static u8 szp[256], sz[256];
#define BC (z.b << 8 | z.c)
#define DE (z.d << 8 | z.e)
#define HL (z.h << 8 | z.l)
static void sBC(u16 v) { z.b = v >> 8; z.c = v; }
static void sDE(u16 v) { z.d = v >> 8; z.e = v; }
static void sHL(u16 v) { z.h = v >> 8; z.l = v; }
static u8 sig(void) { return rd(z.pc++); }
static u16 sig16(void) { u16 v = rd16(z.pc); z.pc += 2; return v; }
static void push(u16 v) { z.sp -= 2; wr16(z.sp, v); }
static u16 pop(void) { u16 v = rd16(z.sp); z.sp += 2; return v; }
static void add8(u8 v, int c) { int r = z.a + v + c; z.f = sz[r & 255] | (r >> 8 & 1) | ((z.a ^ v ^ r) & HF) | (((z.a ^ ~v) & (z.a ^ r) & 0x80) >> 5); z.a = r; }
static u8 sub8(u8 v, int c) { int r = z.a - v - c; z.f = sz[r & 255] | NF | (r >> 8 & 1) | ((z.a ^ v ^ r) & HF) | (((z.a ^ v) & (z.a ^ r) & 0x80) >> 5); return r; }
static u8 inc8(u8 v) { v++; z.f = (z.f & CF) | sz[v] | (v == 0x80 ? PF : 0) | ((v & 15) ? 0 : HF); return v; }
static u8 dec8(u8 v) { v--; z.f = (z.f & CF) | NF | sz[v] | (v == 0x7F ? PF : 0) | ((v & 15) == 15 ? HF : 0); return v; }
static u16 add16(u16 a, u16 b) { u32 r = a + b; z.f = (z.f & (SF | ZF | PF)) | (r >> 16 & 1) | ((a ^ b ^ r) >> 8 & HF) | (r >> 8 & (XF | YF)); return r; }
static void adc16(u16 b) { u32 a = HL, r = a + b + (z.f & 1); z.f = (r >> 16 & 1) | ((a ^ b ^ r) >> 8 & HF) | (r >> 8 & (SF | XF | YF)) | ((r & 0xFFFF) ? 0 : ZF) | (((a ^ ~b) & (a ^ r) & 0x8000) >> 13); sHL(r); }
static void sbc16(u16 b) { u32 a = HL, r = a - b - (z.f & 1); z.f = NF | (r >> 16 & 1) | ((a ^ b ^ r) >> 8 & HF) | (r >> 8 & (SF | XF | YF)) | ((r & 0xFFFF) ? 0 : ZF) | (((a ^ b) & (a ^ r) & 0x8000) >> 13); sHL(r); }
static void alu(int o, u8 v) {
    switch (o) {
    case 0: add8(v, 0); break; case 1: add8(v, z.f & 1); break; case 2: z.a = sub8(v, 0); break; case 3: z.a = sub8(v, z.f & 1); break;
    case 4: z.a &= v; z.f = szp[z.a] | HF; break; case 5: z.a ^= v; z.f = szp[z.a]; break; case 6: z.a |= v; z.f = szp[z.a]; break;
    case 7: sub8(v, 0); z.f = (z.f & ~(XF | YF)) | (v & (XF | YF)); }
}
static u8 rota(int o, u8 v) {
    u8 c, r;
    switch (o) {
    case 0: c = v >> 7; r = v << 1 | c; break; case 1: c = v & 1; r = v >> 1 | c << 7; break;
    case 2: c = v >> 7; r = v << 1 | (z.f & 1); break; case 3: c = v & 1; r = v >> 1 | (z.f & 1) << 7; break;
    case 4: c = v >> 7; r = v << 1; break; case 5: c = v & 1; r = v >> 1 | (v & 0x80); break;
    case 6: c = v >> 7; r = v << 1 | 1; break; default: c = v & 1; r = v >> 1; }
    z.f = szp[r] | c; return r;
}
static int cond(int n) { static const u8 m[4] = {ZF, CF, PF, SF}; int s = (z.f & m[n >> 1]) != 0; return n & 1 ? s : !s; }
static u8 *reg8(int n) { switch (n) { case 0: return &z.b; case 1: return &z.c; case 2: return &z.d; case 3: return &z.e; case 4: return &z.h; case 5: return &z.l; case 7: return &z.a; } return 0; }
static u16 rp(int n, u16 *ii) { return n == 0 ? BC : n == 1 ? DE : n == 2 ? (ii ? *ii : HL) : z.sp; }
static void srp(int n, u16 *ii, u16 v) { if (n == 0) sBC(v); else if (n == 1) sDE(v); else if (n == 2) { if (ii) *ii = v; else sHL(v); } else z.sp = v; }

static int ed(void) {
    u8 op = sig(); int x = op >> 6, y = op >> 3 & 7, zz = op & 7, p = y >> 1, q = y & 1; u16 a; u8 v;
    if (x == 1) switch (zz) {
        case 0: v = entra(z.c); if (y != 6) *reg8(y) = v; z.f = (z.f & CF) | szp[v]; return 12;
        case 1: sale(z.c, y == 6 ? 0 : *reg8(y)); return 12;
        case 2: if (q) adc16(rp(p, 0)); else sbc16(rp(p, 0)); return 15;
        case 3: a = sig16(); if (q) srp(p, 0, rd16(a)); else wr16(a, rp(p, 0)); return 20;
        case 4: v = z.a; z.a = 0; z.a = sub8(v, 0); return 8;
        case 5: z.pc = pop(); return 14;
        case 6: z.im = y > 2 ? y - 1 : y > 1 ? 1 : 0; if (op == 0x5E) z.im = 2; if (op == 0x56) z.im = 1; return 8;
        case 7: switch (y) {
            case 0: case 1: return 9;
            case 2: z.a = 0; z.f = (z.f & CF) | sz[0]; return 9; case 3: z.a = z.r; z.f = (z.f & CF) | sz[z.a] | (z.iff ? PF : 0); return 9;
            case 4: v = rd(HL); wr(HL, z.a << 4 | v >> 4); z.a = (z.a & 0xF0) | (v & 15); z.f = (z.f & CF) | szp[z.a]; return 18;
            case 5: v = rd(HL); wr(HL, v << 4 | (z.a & 15)); z.a = (z.a & 0xF0) | v >> 4; z.f = (z.f & CF) | szp[z.a]; return 18; } return 8; }
    if (x == 2 && y >= 4 && zz < 4) {
        int d = y & 1 ? -1 : 1, rep = y >= 6, r = 0;
        switch (zz) {
        case 0: v = rd(HL); wr(DE, v); sHL(HL + d); sDE(DE + d); sBC(BC - 1); z.f = (z.f & (SF | ZF | CF)) | (BC ? PF : 0); r = BC != 0; break;
        case 1: v = rd(HL); { u8 c = z.f & CF, k = z.a - v; sHL(HL + d); sBC(BC - 1); z.f = c | NF | (sz[k] & (SF | ZF)) | ((z.a ^ v ^ k) & HF) | (BC ? PF : 0); r = BC && k; } break;
        case 2: v = entra(z.c); wr(HL, v); sHL(HL + d); z.b--; z.f = sz[z.b] | NF; r = z.b != 0; break;
        case 3: v = rd(HL); z.b--; sale(z.c, v); sHL(HL + d); z.f = sz[z.b] | NF; r = z.b != 0; break; }
        if (rep && r) { z.pc -= 2; return 21; } return 16;
    }
    desconocida = 0xED00 | op; return 8;
}
static int cb(u16 *ii) {
    u16 a = HL; int t = 8; if (ii) { a = *ii + (int8_t)sig(); t = 23; }
    u8 op = sig(); int x = op >> 6, y = op >> 3 & 7, n = op & 7; int m = ii || n == 6; u8 v = m ? rd(a) : *reg8(n);
    if (m && !ii) t = 15;
    if (x == 1) { u8 k = v & 1 << y; z.f = (z.f & CF) | HF | (k ? k & SF : ZF | PF) | (v & (XF | YF)); return ii ? 20 : m ? 12 : 8; }
    v = x == 0 ? rota(y, v) : x == 2 ? v & ~(1 << y) : v | 1 << y;
    if (m) wr(a, v); if (!ii || n != 6) if (n != 6) *reg8(n) = v;
    return t;
}
static int una(u16 *ii) {
    u8 op = sig(); int x = op >> 6, y = op >> 3 & 7, n = op & 7, p = y >> 1, q = y & 1, t; u16 a, w; u8 v;
#define M() (ii ? (u16)(*ii + (int8_t)sig()) : (u16)HL)
#define TI (ii ? 12 : 0)
    if (op == 0xCB) return cb(ii); if (op == 0xED) return ed();
    if (op == 0xDD) return 4 + una(&z.ix); if (op == 0xFD) return 4 + una(&z.iy);
#define IH ((u8 *)ii + 1)
#define IL ((u8 *)ii)
#define RG(k) (ii && (k) == 4 ? IH : ii && (k) == 5 ? IL : reg8(k))
    if (x == 1) {
        if (op == 0x76) { z.halt = 1; z.pc--; return 4; }
        if (n == 6) { a = M(); *reg8(y) = rd(a); return 7 + (ii ? 8 : 0); }
        if (y == 6) { a = M(); wr(a, *reg8(n)); return 7 + (ii ? 8 : 0); }
        *RG(y) = *RG(n); return 4;
    }
    if (x == 2) { if (n == 6) { alu(y, rd(M())); return 7 + (ii ? 8 : 0); } alu(y, *RG(n)); return 4; }
    if (x == 0) switch (n) {
        case 0: if (y == 0) return 4;
                if (y == 1) { v = z.a; z.a = z.a2; z.a2 = v; v = z.f; z.f = z.f2; z.f2 = v; return 4; }
                v = sig(); if (y == 2) { if (--z.b) { z.pc += (int8_t)v; return 13; } return 8; }
                if (y == 3 || cond(y - 4)) { z.pc += (int8_t)v; return 12; } return 7;
        case 1: if (!q) { srp(p, ii, sig16()); return 10; } if (ii) *ii = add16(*ii, rp(p, ii)); else sHL(add16(HL, rp(p, 0))); return 11;
        case 2: switch (y) {
            case 0: wr(BC, z.a); return 7; case 1: z.a = rd(BC); return 7; case 2: wr(DE, z.a); return 7; case 3: z.a = rd(DE); return 7;
            case 4: a = sig16(); wr16(a, rp(2, ii)); return 16; case 5: a = sig16(); srp(2, ii, rd16(a)); return 16;
            case 6: a = sig16(); wr(a, z.a); return 13; default: a = sig16(); z.a = rd(a); return 13; }
        case 3: srp(p, ii, rp(p, ii) + (q ? -1 : 1)); return 6;
        case 4: if (y == 6) { a = M(); wr(a, inc8(rd(a))); return 11 + (ii ? 8 : 0); } *RG(y) = inc8(*RG(y)); return 4;
        case 5: if (y == 6) { a = M(); wr(a, dec8(rd(a))); return 11 + (ii ? 8 : 0); } *RG(y) = dec8(*RG(y)); return 4;
        case 6: if (y == 6) { a = M(); v = sig(); wr(a, v); return 10 + (ii ? 5 : 0); } *RG(y) = sig(); return 7;
        case 7: switch (y) {
            case 0: case 1: case 2: case 3: { u8 k = z.f & (SF | ZF | PF); z.a = rota(y, z.a); z.f = k | (z.f & CF) | (z.a & (XF | YF)); return 4; }
            case 4: { int c = z.f & CF, d = 0; if ((z.a & 15) > 9 || (z.f & HF)) d = 6; if (z.a > 0x99 || c) { d |= 0x60; c = 1; }
                      if (z.f & NF) z.a -= d; else z.a += d; z.f = (z.f & NF) | szp[z.a] | c; return 4; }
            case 5: z.a = ~z.a; z.f |= HF | NF; return 4;
            case 6: z.f = (z.f & (SF | ZF | PF)) | CF; return 4; default: z.f = (z.f & (SF | ZF | PF)) | (z.f & CF ? HF : CF); return 4; } }
    switch (n) {
    case 0: if (cond(y)) { z.pc = pop(); return 11; } return 5;
    case 1: if (!q) { w = pop(); if (p == 3) { z.a = w >> 8; z.f = w; } else srp(p, ii, w); return 10; }
            if (p == 0) { z.pc = pop(); return 10; }
            if (p == 1) { u8 k[6] = {z.b, z.c, z.d, z.e, z.h, z.l}; z.b = z.b2; z.c = z.c2; z.d = z.d2; z.e = z.e2; z.h = z.h2; z.l = z.l2;
                          z.b2 = k[0]; z.c2 = k[1]; z.d2 = k[2]; z.e2 = k[3]; z.h2 = k[4]; z.l2 = k[5]; return 4; }
            if (p == 2) { z.pc = rp(2, ii); return 4; } z.sp = rp(2, ii); return 6;
    case 2: a = sig16(); if (cond(y)) z.pc = a; return 10;
    case 3: switch (y) {
        case 0: z.pc = sig16(); return 10; case 2: sale(sig(), z.a); return 11; case 3: z.a = entra(sig()); return 11;
        case 4: w = rd16(z.sp); wr16(z.sp, rp(2, ii)); srp(2, ii, w); return 19;
        case 5: w = DE; sDE(HL); sHL(w); return 4; case 6: z.iff = 0; return 4; default: z.iff = 2; return 4; }
    case 4: a = sig16(); if (cond(y)) { push(z.pc); z.pc = a; return 17; } return 10;
    case 5: if (!q) { if (p == 3) push(z.a << 8 | z.f); else push(rp(p, ii)); return 11; } a = sig16(); push(z.pc); z.pc = a; return 17;
    case 6: alu(y, sig()); return 7;
    default: push(z.pc); z.pc = y * 8; return 11; }
}

/* ---------------------------------------------------------------- BIOS */
static int bios(int pc) {          /* hace la funcion; ciclos que cuesta */
    switch (pc) {
    case 0x0024: z.iff = 0; { int g = z.h >> 6; a8 = (a8 & ~(3 << g * 2)) | (z.a & 3) << g * 2; } return 250;
    case 0x0030: {                              /* CALLF: detras van la ranura y la direccion. Aqui la ranura es siempre la del cartucho */
        u16 v = pop(); push(v + 3); z.pc = rd16(v + 1); return -1; }
    case 0x0038: {                              /* como la BIOS: guarda los dos juegos de registros y llama a H.KEYI */
        u8 k[6]; push(HL); push(DE); push(BC); push(z.a << 8 | z.f);
        push(z.h2 << 8 | z.l2); push(z.d2 << 8 | z.e2); push(z.b2 << 8 | z.c2); push(z.a2 << 8 | z.f2);
        k[0] = z.b; k[1] = z.c; k[2] = z.d; k[3] = z.e; k[4] = z.h; k[5] = z.l; z.b = z.b2; z.c = z.c2; z.d = z.d2; z.e = z.e2; z.h = z.h2; z.l = z.l2;
        z.b2 = k[0]; z.c2 = k[1]; z.d2 = k[2]; z.e2 = k[3]; z.h2 = k[4]; z.l2 = k[5]; k[0] = z.a; z.a = z.a2; z.a2 = k[0]; k[0] = z.f; z.f = z.f2; z.f2 = k[0];
        push(z.iy); push(z.ix); push(0x2FF6); z.pc = 0xFD9A; return -1; }
    case 0x0047: vr[z.c & 63] = z.b; if (z.c < 8) ram[0xF3DF + z.c] = z.b; else if (z.c < 24) ram[0xFFE7 + z.c - 8] = z.b; return 90;
    case 0x005F: if (z.a != 8) { desconocida = 0x5F00 | z.a; return 50; }
        memset(vram, ram[0xF3EB], 0xD400); vr[0] = 0x0E; vr[1] = 0x60; vr[2] = 0x1F; vr[8] = ram[0xFFE7] | 8; vr[9] = 0x80; vr[7] = ram[0xF3EB];
        ram[0xF3DF] = 0x0E; ram[0xF3E0] = 0x60; ram[0xFFE7] = vr[8]; ram[0xFFE8] = 0x80; z.iff = 2; return 400000;
    case 0x0093: psg[z.a & 15] = z.e; apunta(0, z.a & 15, z.e); return 70;
    case 0x009F: if (!n_cola) { z.iff = 2; return -2; } z.a = cola[0]; memmove(cola, cola + 1, 255); n_cola--; return 200;
    case 0x00D5: z.a = stick[z.a % 3]; if (!z.a) z.a = 0; return 150;
    case 0x00D8: z.a = boton[z.a % 5] ? 0xFF : 0; return 150;
    case 0x0138: z.a = a8; return 40;
    case 0x0141: z.a = teclas[z.a & 15]; return 60;
    case 0x0156: n_cola = 0; return 60;
    }
    desconocida = pc; return 50;
}
EXP void prepara(void) {
    int i, j; for (i = 0; i < 256; i++) { int p = 0; for (j = 0; j < 8; j++) p ^= i >> j & 1; sz[i] = (i & (SF | XF | YF)) | (i ? 0 : ZF); szp[i] = sz[i] | (p ? 0 : PF); }
    memset(&z, 0, sizeof z); memset(ram, 0, sizeof ram); memset(vram, 0, sizeof vram); memset(vr, 0, sizeof vr); memset(teclas, 255, sizeof teclas);
    memset(banco, 0, sizeof banco); reloj = cuadro = 0; n_sonido = 0; hm = 0; libre = 0; vf = 0; hay_med = hay_palm = 0; desconocida = -1; n_paradas = 0; memset(fue, 0, sizeof fue);
    n_cola = 0; fh = 0; linea_ant = -1; ram[0xFCC0] = 0; ram[0xFCC1] = 0; for (i = 0xFD9A; i < 0xFFCA; i++) ram[i] = 0xC9; a8 = 0xC0 | 1 << 2;    /* BIOS, cartucho, nada, RAM */
    z.sp = 0xF380; push(0x2FF4); z.pc = 0x4040; z.im = 1;
}
static void saca(void) {
    int j; u16 v; z.ix = pop(); z.iy = pop(); v = pop(); z.a = v >> 8; z.f = v; sBC(pop()); sDE(pop()); sHL(pop());
    u8 k[8] = {z.a, z.f, z.b, z.c, z.d, z.e, z.h, z.l}; v = pop(); z.a = v >> 8; z.f = v; sBC(pop()); sDE(pop()); sHL(pop()); j = 0;
    z.a2 = k[j++]; z.f2 = k[j++]; z.b2 = k[j++]; z.c2 = k[j++]; z.d2 = k[j++]; z.e2 = k[j++]; z.h2 = k[j++]; z.l2 = k[j]; z.iff = 2; z.pc = pop();
}
/* corre hasta que acaben n cuadros o pase por una parada; devuelve los cuadros que ha hecho */
EXP int corre(int n) {
    i64 fin = cuadro + n; int hechos = 0; parado = 0; static int saltada = 0;
    while (cuadro < fin && desconocida < 0) {
        int t = 0;
        if (z.pc < 0x4000 && pag(z.pc) == 0) {
            if (z.pc == 0x2FF6) {                       /* de vuelta de H.KEYI: si es el cuadro, H.TIMI */
                if (vf & 0x80) { vf = 0; u16 q = (ram[0xFC9E] | ram[0xFC9F] << 8) + 1; ram[0xFC9E] = q; ram[0xFC9F] = q >> 8; push(0x2FF8); z.pc = 0xFD9F; t = 300; }
                else { saca(); t = 200; } }
            else if (z.pc == 0x2FF8) { saca(); t = 900; }
            else { int k = bios(z.pc); if (k == -1) t = 250; else if (k == -2) t = 500; else { t = k; z.pc = pop(); } }
        } else {
            if (n_paradas) { int i, aqui = z.pc | (z.pc < 0x8000 && z.pc >= 0x4000 ? banco[0] << 16 : 0);
                if (!saltada) for (i = 0; i < n_paradas; i++) if (paradas[i] == aqui) { parado = aqui; saltada = 1; return hechos; }
                saltada = 0; }
            int ei = z.iff; z.r = (z.r & 0x80) | ((z.r + 1) & 0x7F); t = una(0) + 1;
            if (ei == 0 && z.iff == 2) { z.iff = 1; reloj += t; goto linea; }
            if (z.iff) z.iff = 2;
        }
        reloj += t;
linea:
        { int l = (int)(reloj % (CICLOS_LINEA * LINEAS) / CICLOS_LINEA);
          if (l != linea_ant) { linea_ant = l; int y = l - (LINEAS - 212); if (y >= 0 && ((y + vr[23]) & 255) == vr[19]) fh = 1; } }
        if (reloj / (CICLOS_LINEA * LINEAS) != cuadro) { cuadro++; hechos++; vf |= 0x80; }
        if (z.iff == 2 && (((vf & 0x80) && (vr[1] & 0x20)) || (fh && (vr[0] & 0x10)))) { z.iff = 0; if (z.halt) { z.halt = 0; z.pc++; } push(z.pc); z.pc = 0x38; reloj += 13; }
    }
    return hechos;
}
/* la pantalla: 256 x 212 puntos, cada uno GGGRRRBB. Apagada, el color del borde */
EXP void pantalla(u8 *out) {
    int y; if (!(vr[1] & 0x40)) { memset(out, vr[7], 256 * 212); return; }
    for (y = 0; y < 212; y++) memcpy(out + 256 * y, vram + ((vr[2] >> 5 & 1) * 256 + ((y + vr[23]) & 255)) * 256, 256);
}
/* el estado entero de la maquina, para volver a el: modo 0, lo que ocupa; 1, guarda; 2, recupera */
EXP int estado(u8 *p, int modo) {
    struct { void *d; int n; } t[] = {{ram, sizeof ram}, {vram, sizeof vram}, {vr, sizeof vr}, {pal, sizeof pal}, {psg, sizeof psg}, {banco, sizeof banco}, {&reloj, sizeof reloj},
        {&cuadro, sizeof cuadro}, {&z, sizeof z}, {&a8, 1}, {&psgr, 1}, {&med, 1}, {&hay_med, 1}, {&vdir, 4}, {&vf, 1}, {&libre, sizeof libre}, {&hm, sizeof hm}, {&hx, sizeof hx},
        {&hy, sizeof hy}, {&hnx, sizeof hnx}, {&hny, sizeof hny}, {&hi_, sizeof hi_}, {&hix, sizeof hix}, {&hiy, sizeof hiy}, {&fh, sizeof fh}, {&linea_ant, sizeof linea_ant},
        {cola, sizeof cola}, {&n_cola, sizeof n_cola}, {teclas, sizeof teclas}, {stick, sizeof stick}, {boton, sizeof boton}};
    int i, n = 0;
    for (i = 0; i < (int)(sizeof t / sizeof *t); i++) { if (modo == 1) memcpy(p + n, t[i].d, t[i].n); if (modo == 2) memcpy(t[i].d, p + n, t[i].n); n += t[i].n; }
    return n;
}
EXP int tam_z(void) { return sizeof z; }
