import wollok.game.*
import cuidadores.*
import aves.*
import interfaces.*

object juego {
    const avesEnPantalla = [] 
    var avesAtrapadas = 0
    var avesCaidasAlSuelo = 0
    var nivelActual = 1

    method avesAtrapadas() = avesAtrapadas
    method avesCaidasAlSuelo() = avesCaidasAlSuelo
    method nivelActual() = nivelActual

    method metaAves() = if (nivelActual == 1) 15 else 30
    method maxCaidas() = 5
    method hayViento() = nivelActual == 2
    method tickCaida() = if (nivelActual == 1) 350 else 280
    method tickSpawn() = if (nivelActual == 1) 1100 else 800

    method iniciar() {
        game.clear() 
        avesEnPantalla.clear() 
        avesAtrapadas = 0
        avesCaidasAlSuelo = 0
        nivelActual = 1

        self.cargarNivel()
    }
    method cargarNivel() {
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

        game.onTick(self.tickCaida(), "caidaAves", { avesEnPantalla.forEach({ a => a.caer() }) })
        game.onTick(self.tickSpawn(), "spawnAves", { self.aparecerAve() })
        game.onTick(700, "pestañeo", { avesEnPantalla.forEach({ a => a.pestañear() }) })

        if (self.hayViento()) {
            game.onTick(1000, "viento", { self.aplicarViento() })
        }

        self.configurarColisiones()
    }

    method aplicarViento() {
        avesEnPantalla.forEach({ ave => ave.empujarPorViento() })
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

    method registrarAveAtrapada() {
        avesAtrapadas += 1
        if (avesAtrapadas >= self.metaAves()) {
            self.ganarNivel()
        }
    }

    method registrarAveCaida() {
        avesCaidasAlSuelo += 1
        if (avesCaidasAlSuelo >= self.maxCaidas()) {
            self.gameOver()
        }
    }

    method ganarNivel() {
        self.detenerTicks()
        avesEnPantalla.asList().forEach({ ave => if (game.hasVisual(ave)) { self.removerAve(ave) } })
        avesEnPantalla.clear()
        if (nivelActual == 1) {
            pantallaNivel2.visual().addVisual()
            game.schedule(2500, {
                pantallaNivel2.visual().removeVisual()
                game.clear()
                nivelActual = 2
                avesAtrapadas = 0
                avesCaidasAlSuelo = 0
                self.cargarNivel()
            })
        } else {
            self.mostrarPantallaFinal(pantallaVictoria)
        }
    }

    method gameOver() {
        self.detenerTicks()
        avesEnPantalla.asList().forEach({ ave => if (game.hasVisual(ave)) { self.removerAve(ave) } })
        avesEnPantalla.clear()
        self.mostrarPantallaFinal(pantallaGameOver)
    }

    method mostrarPantallaFinal(pantalla) {
        game.clear()
        pantalla.visual().addVisual()
        keyboard.enter().onPressDo({ 
            pantalla.visual().removeVisual()
            self.volverAlMenu() })
    }

    method detenerTicks() {
        game.removeTickEvent("caidaAves")
        game.removeTickEvent("spawnAves")
        game.removeTickEvent("pestañeo")
        game.removeTickEvent("chequeoAtrapadas")
        game.removeTickEvent("viento")
    }

    method volverAlMenu() {
        self.detenerTicks()
        game.clear() 
        menuPrincipal.cargar() 
    }
}

object fondoGameplay {
    const property visual = new Visual(image = "fondoEcoparque.png", position = game.at(0,0))
}

object pantallaNivel2 {
    const property visual = new Visual(image = "pantallaNivel2.png", position = game.at(0,0))
}

object pantallaGameOver {
    const property visual = new Visual(image = "pantallaGameOver.png", position = game.at(0,0))
}

object pantallaVictoria {
    const property visual = new Visual(image = "pantallaVictoria.png", position = game.at(0,0))
}
