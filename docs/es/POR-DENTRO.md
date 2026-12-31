# Por dentro

| | |
|---|---|
| Bytes explicados | 16.384, el 100 % |
| Programa en BASIC | 284 líneas, 5.799 bytes |
| Código máquina | 3.645 bytes |
| Todo lo demás, con el BASIC | 12.739 bytes |
| Instrucciones | 1.782 |
| Comentadas | 829, el 46,5 % |
| Rutinas y etiquetas | 158 |
| sha1 del volcado | `a66e19e58ac5b4da7db071ca7ead40c28a332198` |

El listado reensambla en **el mismo cartucho, byte a byte**. El programa en texto está en `src/marinebattle.bas`.

De los comentarios del código máquina, 138 están escritos a mano. El resto los pone un programa nuestro: qué variable, qué dato del submarino o qué registro del sonido se toca. Las 284 líneas de BASIC van todas explicadas; a veces una nota sirve para varias seguidas.

## Quién hace qué

El BASIC lleva la portada, los letreros, los niveles y el naufragio. Cada vuelta del juego la hace el código máquina (`vuelta`, 0x9A32). Entre vuelta y vuelta, el BASIC le da un **número al azar** nuevo y mira si te han hundido.

## La pantalla es la mesa de trabajo

Los submarinos, el avión y los barcos son caracteres. Solo son sprites los disparos, las cargas, las bombas y el paracaidista.

Al pintar algo, el programa mira antes qué hay en esa casilla: solo escribe encima **si es agua o cielo**. Así un submarino pasa por detrás de otro sin borrarlo.

## El mar se mueve

Las olas son ocho dibujos que se turnan en los caracteres de la superficie. Se cambia el dibujo una vez y se mueve todo el mar.

## Un trozo que se salta

En 0xA45D quedan cinco bytes de una versión anterior: una instrucción repetida y un salto. El programa pasa por encima y no los ejecuta nunca. Otra rutina, `nada`, 0xA151, solo vuelve: algo hubo ahí.

## Es el que estaba dentro de 3D Tennis

Un trozo de este cartucho, más de dos mil bytes, se quedó en la memoria de [3D Tennis](https://antxiko.github.io/3DTennis-disassembly/es/), también de ASCII.

## Qué se ha comprobado

- Una partida entera, hasta el tercer nivel, con las teclas en nuestro emulador.
- No hemos probado los joysticks.
- No está probado en un MSX de verdad.
