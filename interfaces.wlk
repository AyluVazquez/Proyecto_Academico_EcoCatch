import wollok.game.*
import juego.*
import configuracion.*
import sonido.*//ro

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


object menuPrincipal {
    
    var botonSeleccionado = botonArriba

    const botonArriba = configuracionMenu.botonJugar()
    const botonMedio = configuracionMenu.botonComoJugar()
    const botonAbajo = configuracionMenu.botonCreditos()
    
    const property fondo = new Visual(image = "fondoMenuPrincipal.png")
    const property huellaCursor = new Visual(image = "huella.png", position = game.at(10, 4))

    method botonesDelMenu() {
        return configuracionMenu.botones()
    } 

    method cargar() {
        
        botonSeleccionado = botonArriba
        
        fondo.addVisual()

        self.botonesDelMenu().forEach({ boton => 
            boton.visual().addVisual()
            boton.deseleccionar()
        })

        botonSeleccionado.seleccionar()
        self.actualizarCursor()
        huellaCursor.addVisual()

        keyboard.down().onPressDo({ self.bajar() })
        keyboard.up().onPressDo({ self.subir() })
        keyboard.enter().onPressDo({ self.confirmarSeleccion() })
    }

    method limpiar() {
        fondo.removeVisual()
        self.botonesDelMenu().forEach({ opcion => opcion.visual().removeVisual() })
        huellaCursor.removeVisual()
    }

    method bajar() {
        if (botonSeleccionado == botonArriba) { 
            controlAudio.cambio() //ro
            botonSeleccionado.deseleccionar()
            botonSeleccionado = botonMedio
            botonSeleccionado.seleccionar()
            self.actualizarCursor()
        } else { 
            self.esBotonDelMedio()
        }
    }

    method esBotonDelMedio() {
        if (botonSeleccionado == botonMedio) {
            controlAudio.cambio() //ro
            botonSeleccionado.deseleccionar()
            botonSeleccionado = botonAbajo
            botonSeleccionado.seleccionar()
            self.actualizarCursor()
        }
    }
    

    method subir() {
        if (botonSeleccionado == botonAbajo) {
            controlAudio.cambio() //ro
            botonSeleccionado.deseleccionar()
            botonSeleccionado = botonMedio
            botonSeleccionado.seleccionar()
            self.actualizarCursor()
        } else {
            self.esBotonDelMedioSubiendo()
        }
    }

    method esBotonDelMedioSubiendo() {
        if (botonSeleccionado == botonMedio) {
            controlAudio.cambio() //ro
            botonSeleccionado.deseleccionar()
            botonSeleccionado = botonArriba
            botonSeleccionado.seleccionar()
            self.actualizarCursor()
        }
    }

    method actualizarCursor() {
        huellaCursor.position(game.at(10, botonSeleccionado.posicionY()))
    }

    method confirmarSeleccion() {
        controlAudio.seleccion() //ro
        botonSeleccionado.ejecutarAccion()
    }

}

object menuComoJugar {
    const property visual = new Visual(image = "fondoComoJugar.png", position = game.at(0,0))

    method cargar() {
        visual.addVisual()
        keyboard.c().onPressDo({ self.volver() })
        
    }

    method volver() {
        controlAudio.seleccion()//ro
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
        controlAudio.seleccion() //ro
        game.clear()
        menuPrincipal.cargar()
    }
}


object menuFinNivel1 {
    const property visual = new Visual(image = "menuFinNivel1.png", position = game.at(0,0))

    method cargar() {
        visual.addVisual()
        controlAudio.victoria()//ro
        keyboard.num2().onPressDo({
            controlAudio.seleccion() //ro 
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
            controlAudio.seleccion() //ro
            game.clear()
            juego.recomenzarNivelActual()
            
        })
    }
}


object menuReintentar {
    const property nivel1 = new MenuReintentarBase(
        visual = new Visual(image = "menuReintentarNivel1.png", position = game.at(0,0))
    )

    const property nivel2 = new MenuReintentarBase(
        visual = new Visual(image = "menuReintentarNivel2.png", position = game.at(0,0))
    )
}

object menuGanar {
    const property visual = new Visual(image = "menuGanar.png", position = game.at(0,0))

    method cargar() {
        visual.addVisual()
        controlAudio.victoria()//ro
        keyboard.v().onPressDo({
            controlAudio.seleccion()//ro
            game.clear()
            menuPrincipal.cargar()
            
        })
    }
}


object celdaBlanca {
    var property position = game.center()
    var property image = "cuadraditoBlanco.png"

    method text() = position.x().toString() + "," + position.y().toString()

    method moverArriba() { 
        position = game.at(position.x(), position.y() + 1) 
        }

    method moverAbajo() { 
        position = game.at(position.x(), position.y() - 1) 
        }

    method moverIzquierda() { 
        position = game.at(position.x() - 1, position.y()) 
        }
        
    method moverDerecha() { 
        position = game.at(position.x() + 1, position.y()) 
        }
}