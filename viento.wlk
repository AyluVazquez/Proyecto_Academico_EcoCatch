import wollok.game.*

import interfaces.*

object viento {

    var visuales = []
    //const property sonidoViento = game.sound("viento.mp3") //ro

    method activar(avesEnPantalla, powerUps, obstaculos) {
        //sonidoViento.shouldLoop(true) //ro
        //sonidoViento.play() //ro
        const dir = (0..1).anyOne()
        const pos1 = self.calcularPosicionSegura(dir, avesEnPantalla)
        const pos2 = self.calcularPosicionSegura(dir, avesEnPantalla)
        const imagen = if (dir == 0) "vientoDerecha.png" else "vientoIzquierda.png"

        self.crearVisualDeViento(pos1, imagen)
        self.crearVisualDeViento(pos2, imagen)

        if (dir == 0) {
            avesEnPantalla.forEach({ ave => ave.empujarDerecha() })
            powerUps.forEach({ powerUp => powerUp.empujarDerecha() })
            obstaculos.forEach({ obstaculo => obstaculo.empujarDerecha() })
        } else {
            avesEnPantalla.forEach({ ave => ave.empujarIzquierda() })
            powerUps.forEach({ powerUp => powerUp.empujarIzquierda() })
            obstaculos.forEach({ obstaculo => obstaculo.empujarIzquierda() })
        }
        game.schedule(1000, { self.ocultarAsset() })
    }


    method calcularPosicionSegura(dir, avesEnPantalla) {
        const x = if (dir == 0) 2 else 22
        var y = (5 .. game.height() - 2).anyOne()

        const hayAveAca = avesEnPantalla.any({ ave => ave.position().y() == y })
        if (hayAveAca) {
            y = if (y < game.height() - 2) y + 1 else y - 1
        }
        return game.at(x, y)

    }

    method crearVisualDeViento(posicion, imagen) {
        const visual = new Visual(image = imagen, position = posicion)
        game.addVisual(visual)
        visuales.add(visual)
    }

    method ocultarAsset() {
        visuales.forEach({ v => 
            if (game.hasVisual(v)) { 
                game.removeVisual(v) 
            } 
        })
        visuales = []
        //sonidoViento.stop() //ro
    }
    
}