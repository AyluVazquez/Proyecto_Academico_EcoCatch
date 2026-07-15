import juego.*
import interfaces.*
import wollok.game.*

class BotonMenu {
    
    var property visual = new Visual(image = imagenNormal, position = game.at(10, posicionY))
    const property posicionY
    const property imagenNormal
    const property imagenSeleccionada

    method seleccionar() {
        visual.image(imagenSeleccionada)
    }
    
    method deseleccionar() {
        visual.image(imagenNormal)
    }

    method ejecutarAccion() {
        menuPrincipal.limpiar()
    }

}

class BotonJugar inherits BotonMenu {

    override method ejecutarAccion() {
        super()
        juego.iniciar()
    }
}

class BotonComoJugar inherits BotonMenu {

    override method ejecutarAccion() {
        super()
        menuComoJugar.cargar()
    }
}

class BotonCreditos inherits BotonMenu {

    override method ejecutarAccion() {
        super()
        menuCreditos.cargar()
    }
}

object configuracionMenu {
    const property botones = [botonJugar, botonComoJugar, botonCreditos]

    const property botonJugar = new BotonJugar(
        posicionY = 4,
        imagenNormal = "jugar.png",
        imagenSeleccionada = "jugarSeleccionado.png"
    )

    const property botonComoJugar = new BotonComoJugar(
        posicionY = 2,
        imagenNormal = "comoJugar.png",
        imagenSeleccionada = "comoJugarSeleccionado.png"
    )

    const property botonCreditos = new BotonCreditos(
        posicionY = 0,
        imagenNormal = "creditos.png",
        imagenSeleccionada = "creditosSeleccionado.png"
    )
}