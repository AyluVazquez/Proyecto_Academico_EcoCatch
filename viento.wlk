import wollok.game.*
import aves.*
import interfaces.*

object viento{
    var visuales = []

    method activar(avesEnPantalla) {
        const dir = (0..1).anyOne()
        if (dir == 0) {
            self.mostrarAssetEnColumna(0, "vientoDerecha.png")
            avesEnPantalla.forEach({ ave => ave.empujarDerecha() })
        } else {
            self.mostrarAssetEnColumna(29, "vientoIzquierda.png")
            avesEnPantalla.forEach({ ave => ave.empujarIzquierda() })
        }
        game.schedule(1000, { self.ocultarAsset() })
    }

    method mostrarAssetEnColumna(columna, imagen) {
        self.ocultarAsset()
        (0 .. game.height() - 1).forEach({ fila => 
                                        const visual = new Visual(image = imagen, 
                                                                  position = game.at(columna, fila)) 
            game.addVisual(visual) 
            visuales.add(visual)})
    }

    method ocultarAsset() {
        visuales.forEach({ visual => if (game.hasVisual(visual)) {game.removeVisual(visual)} })
        visuales = []
    }
}