import juego.*
import interfaces.*
import wollok.game.*

object configuracionMenu {
    const property botones = [botonJugar, botonComoJugar, botonCreditos]

    const botonJugar = new BotonMenu(
        visual = new Visual(image = "jugarSeleccionado.png", position = game.at(10, 4)), 
        posicionY = 4,
        imagenNormal = "jugar.png",
        imagenSeleccionada = "jugarSeleccionado.png", 
        accion = { 
            //menuPrincipal.detenerMusica() //ro
            menuPrincipal.limpiar()
            juego.iniciar() 
        }
    )

    const botonComoJugar = new BotonMenu(
        visual = new Visual(image = "comoJugar.png", position = game.at(10, 2)),
        posicionY = 2,
        imagenNormal = "comoJugar.png",
        imagenSeleccionada = "comoJugarSeleccionado.png",
        accion = { 
            menuPrincipal.limpiar()
            menuComoJugar.cargar() 
        }
    )

    const botonCreditos = new BotonMenu(
        visual = new Visual(image = "creditos.png", position = game.at(10, 0)),
        posicionY = 0,
        imagenNormal = "creditos.png",
        imagenSeleccionada = "creditosSeleccionado.png",
        accion = { 
            menuPrincipal.limpiar()
            menuCreditos.cargar() 
        }
    )
}