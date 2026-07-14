import juego.*
import interfaces.*
import wollok.game.*

class BotonMenu {
    const property visual
    const property posicionY
    const property imagenNormal
    const property imagenSeleccionada
    

    method ejecutarAccion() 

    method seleccionar() {
        visual.image(imagenSeleccionada)
    }
    
    method deseleccionar() {
        visual.image(imagenNormal)
    }
}

class BotonJugar inherits BotonMenu {

    override method ejecutarAccion() {
        menuPrincipal.limpiar()
        juego.iniciar()
    }
}

class BotonComoJugar inherits BotonMenu {

    override method ejecutarAccion() {
        menuPrincipal.limpiar()
        menuComoJugar.cargar()
    }
}

class BotonCreditos inherits BotonMenu {

    override method ejecutarAccion() {
        menuPrincipal.limpiar()
        menuCreditos.cargar()
    }
}

object configuracionMenu {
    const property botones = [botonJugar, botonComoJugar, botonCreditos]

    const property botonJugar = new BotonJugar(
        visual = new Visual(image = "jugarSeleccionado.png", position = game.at(10, 4)), 
        posicionY = 4,
        imagenNormal = "jugar.png",
        imagenSeleccionada = "jugarSeleccionado.png"
    )

    const property botonComoJugar = new BotonComoJugar(
        visual = new Visual(image = "comoJugar.png", position = game.at(10, 2)),
        posicionY = 2,
        imagenNormal = "comoJugar.png",
        imagenSeleccionada = "comoJugarSeleccionado.png"
    )

    const property botonCreditos = new BotonCreditos(
        visual = new Visual(image = "creditos.png", position = game.at(10, 0)),
        posicionY = 0,
        imagenNormal = "creditos.png",
        imagenSeleccionada = "creditosSeleccionado.png"
    )
}