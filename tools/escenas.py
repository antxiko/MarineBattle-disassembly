#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. Los dibujos salen de la ROM; lo demas, del cartucho en marcha y jugado solo con las
teclas, menos el nivel 4, donde ponemos nosotros el numero.
Deja en work/medidas.json lo que cuenta la web.   Uso: escenas.py <carpeta de imagenes> <carpeta de sonidos>"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import vdp  # noqa: E402
from maquina import ROM, Maquina, imagen  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
MED = {}
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


def graba(m, nombre, corre):
    m.sonidos()
    a, antes = m.reloj, [(m.reloj, r, m.psg[r]) for r in range(14) if r != 13]      # como estaban los registros
    corre()
    o = onda(antes + m.sonidos(), a, m.reloj)
    ps.a_mp3(o, os.path.join(SON, nombre + ".mp3"))
    print("%-16s %5.1f s  maximo %.2f" % (nombre, len(o) / ps.MUESTREO, float(np.abs(o).max())), flush=True)


class Cinta:
    """Lo que se va viendo, de dos en dos cuadros, para un GIF."""
    def __init__(self, m=None):
        self.m, self.t = m, []

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= 2):
            self.t.append((self.m.cuadro, self.m.indices()))


def pieza(cs, ancho, fondo=None):
    """Unos caracteres del juego, de izquierda a derecha y de arriba abajo, con sus colores."""
    im = Image.new("RGB", (8 * ancho, 8 * (len(cs) // ancho)))
    for i, c in enumerate(cs):
        for f in range(8):
            b, col = ROM[0x3000 + 8 * c + f], ROM[0x3800 + 8 * c + f]
            for k in range(8):
                im.putpixel((8 * (i % ancho) + k, 8 * (i // ancho) + f), tuple(vdp.PALETA[(col >> 4 if b >> (7 - k) & 1 else col & 15) or 1]))
    return im


def dibujos():
    f = ImageFont.load_default(12)
    w = Image.new("RGB", (700, 250), (24, 24, 32))
    d = ImageDraw.Draw(w)

    def pon(x, y, t, cs, ancho):
        d.text((x, y), t, fill=(255, 255, 255), font=f)
        im = pieza(cs, ancho)
        w.paste(im.resize((im.width * 4, im.height * 4), Image.NEAREST), (x, y + 16))
    for k in range(4):
        pon(10 + 170 * k, 6, str(50 + 10 * k), [0x70 + 12 * k + i for i in range(3)], 3)
        pon(110 + 170 * k, 6, "", [0x70 + 12 * k + 6 + i for i in range(3)][:2], 2)
    pon(10, 80, "10 - 40", [0x4C + i for i in range(6)], 3)
    pon(120, 80, "", [0x4C + 12 + i for i in range(6)], 3)
    pon(240, 80, "0 - 300", [0x64 + i for i in range(6)], 3)
    pon(360, 80, "", [0x40 + i for i in range(6)], 3)
    pon(470, 80, "", [0xA0 + i for i in range(3)], 3)
    w.crop((0, 0, 700, 170)).save(os.path.join(CAR, "dibujos.png"))


def portada():
    m = Maquina()
    m.enciende()
    m.hasta(0x99EE, tope=3000)
    c = Cinta(m)
    while m.linea() < 200:
        m.cuadros(1)
        c()
    for _ in range(420):
        m.cuadros(1)
        c()
    gif(c.t, "portada")


def partida():
    p = J.Partida()
    m, n = p.m, 0
    fotos = set()
    while True:
        n += 1
        c = Cinta(m)
        p.mira = c if n == 1 else lambda: None
        r = p.nivel()
        if n == 1:
            gif(c.t[:900], "nivel_1")
        if r == "pasa" and "pasa" not in fotos:
            fotos.add("pasa")
            p.espera(lambda q: q == 454)
            png(m, "completo")
        if r == "hundido" and "hundido" not in fotos:
            fotos.add("hundido")
            c = Cinta(m)
            while m.linea() < 400:
                m.cuadros(1)
                c()
            gif(c.t, "hundido", pausa=600)
        if r == "tiempo" or r == "hundido" and m.mem[0xE004] == 0:
            break
    p.espera(lambda q: q == 524)
    png(m, "fin")
    MED["niveles"] = p.niveles
    print(p.niveles)


def nivel_4():
    """El cuarto nivel, poniendo nosotros el numero: el avion de mas valor."""
    p = J.Partida()
    m = p.m
    p.espera(lambda n: 252 <= n <= 262)
    p.espera(lambda n: 266 <= n <= 270)
    m.mem[0xE002], m.mem[0xE093] = 15, 3
    p.nivel(para=lambda: m.mem[0xE013] == 0x12 and m.mem[0xE016] == 0)
    png(m, "nivel_4")


def sonidos():
    p = J.Partida()
    m = p.m
    q = {"carga": lambda: m.mem[0xE090] == 7, "tiro": lambda: m.mem[0xE096] == 3, "acierto": lambda: any(m.mem[0xE04C + 8 * i] == 1 for i in range(8)), "municion": lambda: m.mem[0xE0A1] == 4,
         "recogido": lambda: m.mem[0xE0A3] == 3 and m.mem[0xE0A2] == 1, "perdido": lambda: m.mem[0xE0A3] == 3 and m.mem[0xE0A2] == 0}
    falta = dict(q)

    def mira():
        for n in list(falta):
            if falta[n]():
                e = m.guarda()
                k = m.teclas[8]
                del falta[n]
                graba(m, n, lambda: m.cuadros(45))
                m.recupera(e)
                m.teclas[8] = k
                m.sonidos()
    p.mira = mira
    for _ in range(12):
        if p.nivel() == "tiempo" or not falta or m.mem[0xE004] == 0:
            break
    print("faltan", list(falta))
    p = J.Partida()
    m = p.m
    p.decide = lambda: None                                             # quieto, hasta que lo hunden
    p.nivel()
    graba(m, "naufragio", lambda: m.cuadros(110))


if __name__ == "__main__":
    for d in (CAR, SON):
        os.makedirs(d, exist_ok=True)
    que = sys.argv[3:] or ["dibujos", "portada", "partida", "nivel_4", "sonidos"]
    if os.path.exists("work/medidas.json"):
        MED.update(json.load(open("work/medidas.json", encoding="utf-8")))
    for q in que:
        globals()[q]()
    json.dump(MED, open("work/medidas.json", "w", encoding="utf-8"), indent=1)
