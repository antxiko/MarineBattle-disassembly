#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Marine Battle'
EDITOR = 'ASCII'
ANIO = 1983
REPOSITORIO = 'https://github.com/antxiko/MarineBattle-disassembly'
SHA1 = 'a66e19e58ac5b4da7db071ca7ead40c28a332198'
TAM = 16384
CODIGO = 3645
DATOS = 12739
RUTINAS = 158
INSTRUCCIONES = 1782
COMENTARIOS = 829


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Marine Battle</em> es un juego de ASCII de 1983 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Marine Battle</em> is a 1983 ASCII game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Marine Battle - desensamblado comentado',
        'claim': 'Un barco de guerra entre submarinos y aviones, <b>sin bot&oacute;n de disparo</b>: todo va con la palanca. Si '
                 'no recoges al <b>paracaidista</b> pierdes puntos, y por el fondo pasa un <b>barco fantasma</b> que a veces no '
                 'vale nada.',
        'ficha': ['<b>ASCII, 1983</b>', 'de <b>K. Inaki</b>', '<b>16 KB</b>', '<b>MSX</b>', 'Volcado <b>a66e19e5...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Marine Battle - commented disassembly',
        'claim': 'A warship between submarines and planes, with <b>no fire button</b>: everything is on the stick. Fail to pick '
                 'up the <b>parachutist</b> and you lose points, and along the bottom goes a <b>ghost ship</b> that is sometimes '
                 'worth nothing.',
        'ficha': ['<b>ASCII, 1983</b>', 'by <b>K. Inaki</b>', '<b>16 KB</b>', '<b>MSX</b>', 'Dump <b>a66e19e5...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'controls, points and danger', 'mandos, puntos y peligro'),
  ('THE-RULES.html',
   'LAS-REGLAS.html',
   'The rules',
   'Las reglas',
   'the parachutist and the ghost ship',
   'el paracaidista y el barco fantasma'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'seven noises, in MP3', 'siete ruidos, en MP3'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it says', 'todo lo que dice, traducido')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'nivel_4.png'
