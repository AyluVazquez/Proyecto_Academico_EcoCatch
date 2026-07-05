import wollok.game.*
import cuidadores.*
import aves.*
import frutas.*
import caca.*
import interfaces.*

object juego {

    method iniciar() {
        game.clear() // Borra todo

        fondoGameplay.visual().addVisual()
        game.addVisual(cuidadores)

        // Agregué los assets para testear
        game.addVisual(condor)
        game.addVisual(flamenco)
        game.addVisual(guacamayo)
        game.addVisual(colibri)
        game.addVisual(mandarina)
        game.addVisual(calafate)
        game.addVisual(caca1)
        game.addVisual(caca2)
        game.addVisual(corazon)

        //Lo mismo con los contadores
        game.addVisual(contadorVidas)
        game.addVisual(contadorAves)

        game.addVisual(celdaBlanca)
        keyboard.w().onPressDo({ celdaBlanca.moverArriba() })
        keyboard.s().onPressDo({ celdaBlanca.moverAbajo() })
        keyboard.a().onPressDo({ celdaBlanca.moverIzquierda() })
        keyboard.d().onPressDo({ celdaBlanca.moverDerecha() })

        
        keyboard.left().onPressDo({ cuidadores.moverALaIzquierda() })
        keyboard.right().onPressDo({ cuidadores.moverALaDerecha() })
        
        
        keyboard.z().onPressDo({ self.volverAlMenu() })
    }

    method volverAlMenu() {
        game.clear() 
        menuPrincipal.cargar() 
    }
}

object fondoGameplay {
    const property visual = new Visual(image = "fondoEcoparque.png", position = game.at(0,0))
}