import wollok.game.*
import cuidadores.*
import aves.*
import frutas.*
import caca.*

object juego {

    method iniciar() {
        // La visual de los cuidadores
        game.addVisual(cuidadores)

        // Cuando presiono la tecla se mueve
        keyboard.left().onPressDo { 
            cuidadores.moverALaIzquierda() }

        keyboard.right().onPressDo { 
            cuidadores.moverALaDerecha() }

        // Agregamos los assets para probar
        game.addVisual(condor)
        game.addVisual(flamenco)
        game.addVisual(guacamayo)
        game.addVisual(colibri)
        game.addVisual(mandarina)
        game.addVisual(calafate)
        game.addVisual(caca1)
        game.addVisual(caca2)
        game.addVisual(corazon)

    }
}