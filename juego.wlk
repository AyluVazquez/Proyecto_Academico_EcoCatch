import wollok.game.*
import cuidadores.*
import aves.*
import interfaces.*
import nivel1.*
import nivel2.*
import viento.*
import powerUps.*
import obstaculos.*

object juego {
    const avesEnPantalla = [] 
    const powerUps = []
    const obstaculos = []
    //const property ambiente = game.sound("sonidoDeFondoNiveles.mp3") //ro
    //const property sonidoDerrota = game.sound("derrota.mp3") //ro
    //const property sonidoVictoria = game.sound("victoria.mp3") //ro
    //const property sonidoSplat = game.sound("caca.mp3") //ro
    //const property sonidoFruta = game.sound("frutas.mp3") //ro
    //const property sonidoCorazon = game.sound("corazon.mp3")//ro
    var avesAtrapadas = 0
    var avesCaidasAlSuelo = 0
    var nivelActual = 1
    var vidas = 5

    method avesAtrapadas() = avesAtrapadas
    method avesCaidasAlSuelo() = avesCaidasAlSuelo
    method nivelActual() = nivelActual
    method vidas() = vidas

    method configNivel() = if (nivelActual == 1) nivel1 else nivel2
    method metaAves() = self.configNivel().metaAves()
    method maxCaidas() = self.configNivel().maxCaidas()
    method hayViento() = self.configNivel().hayViento()
    method tickCaida() = self.configNivel().tickCaida()
    method tickSpawn() = self.configNivel().tickSpawn()
    method tickPowerUps() = self.configNivel().tickPowerUps()

    method iniciar() {
        nivelActual = 1
        self.prepararEIniciarNivel()
    }

    //method hacerRuidoCaca() {
    //    sonidoSplat.play()
    //} //ro

   
    //method hacerRuidoAveMuerta() {
    //    game.sound("sonidoMuerte.mp3").play() 
    //}//ro
    

    //method sonarFruta() = sonidoFruta.play() //ro
    //method sonarCorazon() = sonidoCorazon.play() //ro


    method prepararEIniciarNivel() {
        self.detenerTicks()
        avesEnPantalla.clear()
        powerUps.clear()
        obstaculos.clear()
        avesAtrapadas = 0
        avesCaidasAlSuelo = 0
        vidas = 5
        
        self.configNivel().estaActivo(true)

        self.cargarNivel()
        marcadorAves.actualizar()
        marcadorVidas.actualizar()
    }

    method cargarNivel() {
        const fondo = new Visual(image = self.configNivel().fondo(), position = game.at(0,0))
        fondo.addVisual()
        //ambiente.shouldLoop(true) //ro 
        //ambiente.play() //ro
        
        game.addVisual(cuidadores)
        game.addVisual(marcadorAves)
        game.addVisual(marcadorVidas)

        // Controles del cuidador
        keyboard.left().onPressDo({ cuidadores.moverALaIzquierda() })
        keyboard.right().onPressDo({ cuidadores.moverALaDerecha() })
        keyboard.z().onPressDo({ self.volverAlMenu() }) 

        // Ticks de gameplay
        game.onTick(self.tickCaida(), "caidaAves", { avesEnPantalla.forEach({ a => a.caer() }) })
        game.onTick(self.tickSpawn(), "spawnAves", { self.aparecerAve() })
        game.onTick(700, "pestañeo", { avesEnPantalla.forEach({ a => a.pestañear() }) })
        game.onTick(self.tickPowerUps(), "spawnPowerUps", { self.aparecerPowerUp() })        
        game.onTick(3500, "spawnObstaculos", { self.aparecerObstaculo() })
        game.onTick(400, "gravedadElementos", {
            powerUps.forEach({ p => p.caer() })
            obstaculos.forEach({ c => c.caer() })
        })

        if (self.hayViento()) {
            game.onTick(5000, "viento", { viento.activar(avesEnPantalla, powerUps, obstaculos) })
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
        if (self.configNivel().estaActivo()) {
            avesAtrapadas += 1
            marcadorAves.actualizar()
            if (avesAtrapadas >= self.metaAves()) {
                self.ganarNivel()
            }
        }
    }

    method registrarAveCaida() {
        if (self.configNivel().estaActivo()) {
            vidas -= 1
            marcadorVidas.actualizar()
            if (vidas <= 0) {
                self.gameOver()
            }
        }
    }
  
  
    method aparecerPowerUp() {
        const x = (4 .. game.width() - 4).anyOne()
        const posicionInicial = game.at(x, game.height() - 1)
        var max = 3
        
        if (nivelActual == 2) {max = 4}
        const tipo = (1..max).anyOne()
        const nuevoPowerUp = if (tipo == 1) new Mandarina(position = posicionInicial)
                else if (tipo == 2) new Calafate(position = posicionInicial)
                else if (tipo == 3) new Corazon(position = posicionInicial)
                else new Frutilla(position = posicionInicial)
                powerUps.add(nuevoPowerUp)
                game.addVisual(nuevoPowerUp)
    }

    method aparecerObstaculo() {
        const x = (4 .. game.width() - 4).anyOne()
        const posicionInicial = game.at(x, game.height() - 1)
        var max = 2

        if (nivelActual == 2) {max = 3}
        const tipo = (1..max).anyOne()
        const nuevoObstaculo = if (tipo == 1) new Caca1(position = posicionInicial)
                else if (tipo == 2) new Caca2(position = posicionInicial)
                else new Caca3(position = posicionInicial)
                obstaculos.add(nuevoObstaculo)
                game.addVisual(nuevoObstaculo)
    }

   method removerPowerUp(powerUp) {
        powerUps.remove(powerUp)
        if (game.hasVisual(powerUp)) {
            game.removeVisual(powerUp)
        }
    }  

    method removerObstaculo(obstaculo) {
        obstaculos.remove(obstaculo)
        if (game.hasVisual(obstaculo)) {
            game.removeVisual(obstaculo)
        }
    }
    method recuperarVida() {
      if (vidas < 5) {
          vidas += 1
          marcadorVidas.actualizar() 
      }
  }

    method ganarNivel() {
        self.configNivel().estaActivo(false)
        self.detenerTicks()
        //if (ambiente.played()) {
        //    ambiente.stop() 
        //} //ro
       
        game.clear()
        //sonidoVictoria.play() //ro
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
        self.configNivel().estaActivo(false)
        self.detenerTicks()
        //if (ambiente.played()) {
        //    ambiente.stop()
        //} //ro
        
        game.clear()
        //sonidoDerrota.play() //ro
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
        game.removeTickEvent("spawnPowerUps")
        game.removeTickEvent("spawnObstaculos")
        game.removeTickEvent("gravedadElementos")
    }

    method volverAlMenu() {
        self.detenerTicks()
        // if (ambiente.played()) {
        //    ambiente.stop() 
        //} //ro
    
        game.clear() 
        menuPrincipal.cargar() 
    }
}

object fondoNivel1 {
    const property visual = new Visual(image = "fondoEcoparque1.png", position = game.at(0,0))
}

object fondoNivel2 {
    const property visual = new Visual(image = "fondoNivel2.0.png", position = game.at(0,0))
}