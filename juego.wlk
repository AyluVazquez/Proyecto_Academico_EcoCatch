import wollok.game.*
import cuidadores.*
import aves.*
import interfaces.*
import nivel1.*
import nivel2.*
import viento.*

object juego {
    const avesEnPantalla = [] 
    var avesAtrapadas = 0
    var avesCaidasAlSuelo = 0
    var nivelActual = 1

    method avesAtrapadas() = avesAtrapadas
    method avesCaidasAlSuelo() = avesCaidasAlSuelo
    method nivelActual() = nivelActual

    method configNivel() = if (nivelActual == 1) nivel1 else nivel2
    method metaAves() = self.configNivel().metaAves()
    method maxCaidas() = self.configNivel().maxCaidas()
    method hayViento() = self.configNivel().hayViento()
    method tickCaida() = self.configNivel().tickCaida()
    method tickSpawn() = self.configNivel().tickSpawn()

    method iniciar() {
        nivelActual = 1
        self.prepararEIniciarNivel()
    }

    method prepararEIniciarNivel() {
        self.detenerTicks()
        avesEnPantalla.clear() 
        avesAtrapadas = 0
        avesCaidasAlSuelo = 0

        self.cargarNivel()
    }

    method cargarNivel() {
        const fondo = new Visual(image = self.configNivel().fondo(), position = game.at(0,0))
        fondo.addVisual()
        
        game.addVisual(cuidadores)

        // Marcadores dinámicos
        //game.addVisual(marcadorVidas)
        //game.addVisual(marcadorAves)

        // Controles del cuidador
        keyboard.left().onPressDo({ cuidadores.moverALaIzquierda() })
        keyboard.right().onPressDo({ cuidadores.moverALaDerecha() })
        keyboard.z().onPressDo({ self.volverAlMenu() }) 

        // Ticks de gameplay
        game.onTick(self.tickCaida(), "caidaAves", { avesEnPantalla.forEach({ a => a.caer() }) })
        game.onTick(self.tickSpawn(), "spawnAves", { self.aparecerAve() })
        game.onTick(700, "pestañeo", { avesEnPantalla.forEach({ a => a.pestañear() }) })

        if (self.hayViento()) {
            game.onTick(5000, "viento", { viento.activar(avesEnPantalla) })
        }

        self.configurarColisiones()
    }



    method aparecerAve() {
        const x = (4 .. game.width() - 4).anyOne()
        const posicionInicial = game.at(x, game.height() - 1)
        var maxOpciones = 4 

        if (nivelActual == 1) {
            maxOpciones = 4
        } else {
            maxOpciones = 6
        }

        const tipo = (1 .. maxOpciones).anyOne()

        const nuevaAve = if (tipo == 1) new Condor(position = posicionInicial)
                  else if (tipo == 2) new Guacamayo(position = posicionInicial)
                  else if (tipo == 3) new Colibri(position = posicionInicial)
                  else if (tipo == 4) new Flamenco(position = posicionInicial)
                  else if (tipo == 5) new Coscoroba(position = posicionInicial) 
                  else new Cardenal(position = posicionInicial)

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
        game.clear()
        if (nivelActual == 1) {
            menuFinNivel1.cargar()
        } else {
            menuGanar.cargar()
        }
    }

    method pasarANivel2() {
        game.clear() 
        nivelActual = 2
        self.prepararEIniciarNivel()
    }

    method recomenzarNivelActual() {
        self.prepararEIniciarNivel()
    }

    method gameOver() {
        self.detenerTicks()
        game.clear()
        
        if (nivelActual == 1) {
            menuReintentarNivel1.cargar()
        } else {
            menuReintentarNivel2.cargar()
        }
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

object fondoNivel1 {
    const property visual = new Visual(image = "fondoEcoparque.png", position = game.at(0,0))
}

object fondoNivel2 {
    const property visual = new Visual(image = "fondoNivel2.png", position = game.at(0,0))
}