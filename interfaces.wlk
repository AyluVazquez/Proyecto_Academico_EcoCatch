import wollok.game.*
import juego.*
import configuracion.*

class Visual {
    var property position = game.at(0,0)
    var property image = ""
    
    method addVisual() {
        if (not game.hasVisual(self)) 
        game.addVisual(self)
    }

    method removeVisual() {
        if (game.hasVisual(self)) 
        game.removeVisual(self)
    }
}

class BotonMenu {
    const property visual
    const property posicionY
    const property accion 
    const property imagenNormal
    const property imagenSeleccionada
    //const property sonidoClick = game.sound("seleccionBoton.mp3")//ro

    method ejecutarAccion() {
        //if (not sonidoClick.played()) { //ro
        //    sonidoClick.play()
       // }
        //sonidoClick.play() //ro
        accion.apply() 
    }

    method seleccionar() {
        visual.image(imagenSeleccionada)
    }
    
    method deseleccionar() {
        visual.image(imagenNormal)
    }
}

object menuPrincipal {
    const property fondo = new Visual(image = "fondoMenuPrincipal.png")
    const property huellaCursor = new Visual(image = "huella.png", position = game.at(10, 4))
    //const property musica = game.sound("menu.mp3")//ro
   
    var indiceActual = 0 
    //var musicaIniciada = false //ro

    //method reproducirSonidoMover() {
   
    //game.sound("cambioBoton.mp3").play()
//}

    //method detenerMusica() { //ro
    //    musica.stop()
    //    musicaIniciada = false
    //}

    method botonesDelMenu() {
        return configuracionMenu.botones()
    } 

    method cargar() {
        //if (not musicaIniciada) { //ro
        //    musica.shouldLoop(true)
        //    musica.play() 
        //    musicaIniciada = true
        //}
       
        indiceActual = 0
        fondo.addVisual()
    

        self.botonesDelMenu().forEach({ boton => 
            boton.visual().addVisual()
            boton.deseleccionar()
        })

        self.botonesDelMenu().get(indiceActual).seleccionar()
        self.actualizarCursor()
        huellaCursor.addVisual()

        keyboard.down().onPressDo({ self.bajar() })
        keyboard.up().onPressDo({ self.subir() })
        keyboard.enter().onPressDo({ self.seleccionar() })
    }

    method limpiar() {
        fondo.removeVisual()
        self.botonesDelMenu().forEach({ opcion => opcion.visual().removeVisual() })
        huellaCursor.removeVisual()
        indiceActual = 0
    }

    method bajar() {
        if (indiceActual < self.botonesDelMenu().size() - 1) {
            //self.reproducirSonidoMover() //ro
            self.botonesDelMenu().get(indiceActual).deseleccionar()
            indiceActual = indiceActual + 1
            self.actualizarCursor()
            self.botonesDelMenu().get(indiceActual).seleccionar()
        }
    }

    method subir() {
        if (indiceActual > 0) {
            //self.reproducirSonidoMover() //ro 
            self.botonesDelMenu().get(indiceActual).deseleccionar()
            indiceActual = indiceActual - 1
            self.actualizarCursor()
            self.botonesDelMenu().get(indiceActual).seleccionar()
        }
    }

    method actualizarCursor() {
        const opcionActual = self.botonesDelMenu().get(indiceActual)
        huellaCursor.position(game.at(10, opcionActual.posicionY()))
    }

    method seleccionar() {
        self.botonesDelMenu().get(indiceActual).ejecutarAccion()
    }
}

object menuComoJugar {
    const property visual = new Visual(image = "fondoComoJugar.png", position = game.at(0,0))

    method cargar() {
        visual.addVisual()
        keyboard.c().onPressDo({ self.volver() })
    }

    method volver() {
        //menuPrincipal.detenerMusica() //ro
        game.clear()
        menuPrincipal.cargar()
    }
}

object menuCreditos {
    const property visual = new Visual(image = "fondoCreditos.png", position = game.at(0,0))

    method cargar() {
        visual.addVisual()
        keyboard.x().onPressDo({ self.volver() })
    }

    method volver() {
        game.clear()
        menuPrincipal.cargar()
    }
}


object menuFinNivel1 {
    const property visual = new Visual(image = "menuFinNivel1.png", position = game.at(0,0))

    method cargar() {
        visual.addVisual()
        keyboard.num2().onPressDo({ 
            game.clear()
            pantallaTransicionNivel2.cargar() 
        })
    }
}

object pantallaTransicionNivel2 {
    const property visual = new Visual(image = "transicionNivel2.png", position = game.at(0,0))

    method cargar() {
        visual.addVisual()
        game.schedule(3000, {
            juego.pasarANivel2() 
        })
    }
}
class MenuReintentarBase {
    const property visual

    method cargar() {
        visual.addVisual()
        keyboard.r().onPressDo({ 
            game.clear()
            juego.recomenzarNivelActual() 
        })
    }
}

object menuReintentarNivel1 inherits MenuReintentarBase(visual = new Visual(image = "menuReintentarNivel1.png", position = game.at(0,0))) {}
object menuReintentarNivel2 inherits MenuReintentarBase(visual = new Visual(image = "menuReintentarNivel2.png", position = game.at(0,0))) {}

object menuGanar {
    const property visual = new Visual(image = "menuGanar.png", position = game.at(0,0))

    method cargar() {
        visual.addVisual()
        keyboard.v().onPressDo({
            game.clear()
            menuPrincipal.cargar()
        })
    }
}


object celdaBlanca {
    var property position = game.center()
    var property image = "cuadraditoBlanco.png"

    method text() = position.x().toString() + "," + position.y().toString()

    method moverArriba() { position = game.at(position.x(), position.y() + 1) }
    method moverAbajo() { position = game.at(position.x(), position.y() - 1) }
    method moverIzquierda() { position = game.at(position.x() - 1, position.y()) }
    method moverDerecha() { position = game.at(position.x() + 1, position.y()) }
}