import wollok.game.*
import cuidadores.*
import aves.*
import interfaces.*

object juego {
    const avesEnPantalla = [] 

    method iniciar() {
        game.clear() 
        avesEnPantalla.clear() 

        fondoGameplay.visual().addVisual()
        game.addVisual(cuidadores)

        //Agrego las visuales de los contadores
        //game.addVisual(contadorVidas)
        //game.addVisual(contadorAves)

        game.addVisual(celdaBlanca)
        keyboard.w().onPressDo({ celdaBlanca.moverArriba() })
        keyboard.s().onPressDo({ celdaBlanca.moverAbajo() })
        keyboard.a().onPressDo({ celdaBlanca.moverIzquierda() })
        keyboard.d().onPressDo({ celdaBlanca.moverDerecha() })

        keyboard.left().onPressDo({ cuidadores.moverALaIzquierda() })
        keyboard.right().onPressDo({ cuidadores.moverALaDerecha() })
        keyboard.z().onPressDo({ self.volverAlMenu() }) 

        game.onTick(350, "caidaAves", { avesEnPantalla.forEach({ a => a.caer() }) })
        game.onTick(1100, "spawnAves", { self.aparecerAve() })
        game.onTick(700, "pestañeo", { avesEnPantalla.forEach({ a => a.pestañear() }) })

        self.configurarColisiones()
    }

    method aparecerAve() {
        const x = (4 .. game.width() - 4).anyOne()
        const posicionInicial = game.at(x, game.height() - 1)
        const tipo = (1..4).anyOne()

        const nuevaAve = if (tipo == 1) new Condor(position = posicionInicial)
                  else if (tipo == 2) new Guacamayo(position = posicionInicial)
                  else if (tipo == 3) new Colibri(position = posicionInicial)
                  else new Flamenco(position = posicionInicial)
                  
        if (nuevaAve.rareza() >= (1..10).anyOne()) {
            avesEnPantalla.add(nuevaAve)
            game.addVisual(nuevaAve)
        }
    }
    
    method removerAve(ave) {
        avesEnPantalla.remove(ave)
    }

    method configurarColisiones() {
        game.onTick(50, "chequeoAtrapadas", {
            avesEnPantalla.forEach({ ave => self.intentarAtrapar(ave) })
        })
    }

    method intentarAtrapar(ave) {
        if (ave.position().y() <= ave.alturaRed() and ave.estaEnRangoDe(redInvisible)) {
            ave.position(game.at(ave.position().x(), ave.alturaRed()))
            ave.serAtrapada()
            return true
        }
        return false
    }

    method volverAlMenu() {
        game.clear() 
        menuPrincipal.cargar() 
    }
}

object fondoGameplay {
    const property visual = new Visual(image = "fondoEcoparque.png", position = game.at(0,0))
}
