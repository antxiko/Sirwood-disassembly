#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Sirwood'
EDITOR = 'Opera Soft'
ANIO = 1990
REPOSITORIO = 'https://github.com/antxiko/Sirwood-disassembly'
SHA1 = '178c34090443a8f9767aed5538342606b0775fb8'
TAM = 175108
CODIGO = 41070
DATOS = 134038
RUTINAS = 2451
INSTRUCCIONES = 19956
COMENTARIOS = 18324


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Sirwood</em> es un juego de Opera Soft de 1990 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Sirwood</em> is a 1990 Opera Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Sirwood - desensamblado comentado',
        'claim': 'Un enano, un bosque, una cueva y un castillo. Con <b>dos finales</b>, un marcador que esconde la mitad de lo '
                 'que coges y unos puntos que se pierden al darle la vuelta a la cinta.',
        'ficha': ['Opera Soft - <b>1990</b>',
                  '<b>un</b> jugador',
                  '<b>cinta</b> de dos caras',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>178c3409...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Sirwood - commented disassembly',
        'claim': 'A dwarf, a forest, a cave and a castle. With <b>two endings</b>, a scoreboard that hides half of what you pick '
                 'up, and a score that gets lost when you flip the tape.',
        'ficha': ['Opera Soft - <b>1990</b>',
                  '<b>one</b> player',
                  'two-sided <b>tape</b>',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>178c3409...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'keys, weapons and enemies', 'teclas, armas y enemigos'),
  ('HOW-TO-WIN.html', 'COMO-SE-GANA.html', 'How to win', 'C&oacute;mo se gana', 'phase by phase', 'fase a fase'),
  ('THE-TALE.html', 'EL-CUENTO.html', 'The tale', 'El cuento', 'the opening, scene by scene', 'el principio, escena a escena'),
  ('THE-MAPS.html', 'LOS-MAPAS.html', 'The maps', 'Los mapas', 'forest, cave and castle', 'el bosque, la cueva y el castillo'),
  ('THE-DRAWINGS.html', 'LOS-DIBUJOS.html', 'The drawings', 'Los dibujos', 'everyone, close up', 'todos, de cerca'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'three tunes and eight effects',
   'tres m&uacute;sicas y ocho efectos'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'the few there are, translated',
   'los pocos que hay, traducidos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'two endings, three black boxes',
   'dos finales y tres huecos negros')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_carga.png'
