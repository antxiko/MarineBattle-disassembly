#!/usr/bin/env python3
"""Jugar una partida, solo con el teclado.

    p = Partida()          empieza y se queda en la primera vuelta del primer nivel
    p.nivel()              juega con el piloto hasta que acaba el nivel o hunden el barco; devuelve "pasa", "hundido" o "tiempo"
    p.entera()             hasta GAME OVER

El piloto lee de la memoria lo que se ve y echa las cuentas con las reglas del codigo: en que momento llega cada disparo a la superficie
y en que sitio, y donde va a estar cada submarino cuando la carga baje hasta el.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402

VUELTA = 0x9A32                                                        # USR3: una vuelta del juego
LEJOS = 48


class Partida:
    def __init__(self, m=None, antes=0):
        m = self.m = m or Maquina()
        self.mira = lambda: None
        self.puntos, self.niveles = 0, []
        m.enciende()
        m.hasta(0x9A22, tope=6000)
        m.cuadros(100 + antes)
        m.pulsa("espacio")
        self.espera(lambda n: n >= 214)
        m.pulsa()

    def espera(self, f, tope=30000):
        for _ in range(tope):
            if f(self.m.linea()):
                return
            self.m.cuadros(1)
            self.mira()
        raise AssertionError("esperando, en la linea %d" % self.m.linea())

    def peligros(self):
        """De cada disparo que sube y cada bomba que cae: en que vuelta llega a la superficie y que sitios del barco alcanza."""
        m, r = self.m, []
        for i in range(20):
            y, x = m.mem[0xE020 + 2 * i], m.mem[0xE021 + 2 * i]
            if y == 0xD1:
                continue
            if y == 0x28:
                t0, bx = 0, x
            elif i < 16:
                t0, bx = max(0, (y - 0x30 + 1) // 2), x - 2
            else:
                t0, bx = max(0, (0x27 - y + 1) // 2), x - 2
            malos = {h for h in range(2, 0x2A) if (4 * h - (bx + 2)) & 255 in (0, *range(0xF0, 256))}
            r.append((t0, t0 + 6, malos))
        return r

    def blancos(self, hx):
        """Si se suelta una carga ahora desde hx: puntos del submarino al que daria, o 0."""
        m, bx = self.m, 4 * (hx + 2)
        mejor = 0
        for i in range(8):
            a = 0xE048 + 8 * i
            y0, x1, estado, espera, tipo, cuenta = m.mem[a], m.mem[a + 1], m.mem[a + 4], m.mem[a + 5], m.mem[a + 6], m.mem[a + 7]
            if estado or x1 > 0xF0 and x1 != 0xFB:
                continue
            paso, dire = i // 2 + 1, -1 if (tipo & 0x30) >= 0x20 else 1
            x1 = x1 - 256 if x1 > 0x80 else x1
            for t in range(max(1, y0 - 4 - 0x30), y0 + 6 - 0x30):
                if t <= espera:
                    continue
                k = (t - espera - cuenta + paso - 1) // paso
                x = x1 + dire * max(0, k)
                if -4 <= x <= 0x2F and 2 <= 4 * x - bx + 16 <= 14:
                    mejor = max(mejor, 10 * (i // 2 + 1))
                    break
        return mejor

    def avion(self, hx):
        m = self.m
        if m.mem[0xE017] or m.mem[0xE016] or m.mem[0xE010] != 0xD1:
            return False
        x = m.mem[0xE013]
        x = x - 256 if x > 0x80 else x
        dire = -1 if m.mem[0xE012] >= 2 else 1
        t = 17
        return 0 <= x + dire * t <= 0x2A and abs(4 * (x + dire * t) + 8 - 4 * (hx + 2)) <= 5

    def posibles(self):
        """Los disparos que aun no han salido: donde darian si cada submarino disparase en cuanto puede."""
        m, r = self.m, {}
        for i in range(8):
            a = 0xE048 + 8 * i
            y0, x1, espera, tipo, cuenta = m.mem[a], m.mem[a + 1], m.mem[a + 5], m.mem[a + 6], m.mem[a + 7]
            if m.mem[a + 4]:
                continue
            paso, dire = i // 2 + 1, -1 if (tipo & 0x30) >= 0x20 else 1
            x1 = x1 - 256 if x1 > 0x80 else x1
            for t in range(max(1, m.mem[0xE091]), LEJOS):
                if t <= espera:
                    continue
                x = x1 + dire * ((t - espera - cuenta + paso - 1) // paso)
                if not -4 <= x < 0x2C:
                    continue
                llega = t + (y0 - 0x30) // 2
                for h in range(2, 0x2A):
                    if -16 <= 4 * h - 4 * (x + 2) <= 0:
                        for q in range(llega, min(llega + 3, LEJOS)):
                            r[h, q] = r.get((h, q), 0) + (3 if i < 4 else 1)
        return r

    def decide(self):
        m = self.m
        hx, malos, luego = m.mem[0xE00D], self.peligros(), self.posibles()
        duro = {(h, t) for a, b, s in malos for h in s for t in range(a, min(b, LEJOS) + 1)}
        meta, bal = None, m.mem[0xE09C]
        sitio = m.w(0xE09A) if m.mem[0xE099] else 0
        if sitio and bal <= 14:
            meta = 2 if sitio == 0x18A0 else 0x29
        capa = {hx: (0, None)}                                          # sitio -> lo que cuesta llegar y el primer paso
        for t in range(1, LEJOS):
            sig = {}
            for h, (c, p) in capa.items():
                for d in (0, -1, 1) if (m.mem[0xE000] + t - 1) % 2 == 0 else (0,):    # el barco solo se mueve una vuelta de cada dos
                    q = h + d
                    if not 2 <= q <= 0x29:
                        continue
                    e = c + (5000 if (q, t) in duro else 0) + luego.get((q, t), 0) * max(1, 12 - t // 4) + (0.1 if d else 0)
                    if meta is not None:
                        e += abs(q - meta) * 0.5
                    if q not in sig or e < sig[q][0]:
                        sig[q] = (e, d if p is None and (d or (m.mem[0xE000] + t - 1) % 2 == 0) else p)
            capa = sig
        mejor, d = min(capa.values(), key=lambda v: v[0])
        quieto = min([c for c, k in capa.values() if not k] or [9999])
        if m.mem[0xE00C] == 0 and bal and quieto < 5000 and quieto <= mejor + 60:
            libre = m.mem[0xE090] == 0 and any(m.mem[0xE018 + 2 * i] == 0xD1 for i in range(4))
            if libre and self.blancos(hx):
                return "abajo"
            if self.avion(hx):
                return "arriba"
        return {None: None, 0: None, -1: "izquierda", 1: "derecha"}[d]

    def nivel(self, para=None):
        m = self.m
        self.espera(lambda n: 268 <= n <= 366)
        while m.hasta(VUELTA, tope=4000) != VUELTA:
            pass
        while True:
            k = self.decide()
            m.pulsa(*((k,) if k else ()))
            self.mira()
            if para and para():
                return None
            q = None
            for _ in range(200):
                q = m.hasta(VUELTA, tope=1)
                if q == VUELTA or 372 <= m.linea() <= 424:
                    break
            if q != VUELTA:
                break
        m.pulsa()
        self.puntos = int("%d%d%d%d0" % tuple(m.mem[0xE008:0xE00C]))
        r = "hundido" if m.linea() < 404 else "pasa" if m.mem[0xE0A6] >= 15 else "tiempo"
        self.niveles.append((m.mem[0xE093] + 1, r, m.mem[0xE0A6], m.mem[0xE0A5], m.mem[0xE0A4], self.puntos))
        return r

    def entera(self, tope=100):
        for _ in range(tope):
            r = self.nivel()
            if r == "tiempo" or r == "hundido" and self.m.mem[0xE004] == 0:
                break
        return self.niveles
