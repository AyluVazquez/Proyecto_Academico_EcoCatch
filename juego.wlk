import wollok.game.*
import cuidadores.*
import aves.*

object juego {

    method iniciar() {
        // La visual de los cuidadores
        game.addVisual(cuidadores)

        // Cuando presiono la tecla se mueve
        keyboard.left().onPressDo { 
            cuidadores.moverALaIzquierda() }

        keyboard.right().onPressDo { 
            cuidadores.moverALaDerecha() }

        // Agregamos las aves para probar
        game.addVisual(condor)
        game.addVisual(flamenco)
        game.addVisual(guacamayo)
        game.addVisual(colibri)
    }
}