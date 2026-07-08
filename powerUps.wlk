import wollok.game.*
import cuidadores.*
import juego.*
import interfaces.*

class PowerUp {
    var property position
    method image()
    method caer() {
        position = position.down(1)
        self.verificarSiTocoSuelo()
    }
    method verificarSiTocoSuelo() {
        if (position.y() <= 0) {
        if ((position.x() - redInvisible.position().x()).abs() <= 2) {
            self.efectoDeColision()
        }
        juego.removerPowerUp(self)
        }
    }
    method efectoDeColision() {}

    method empujarIzquierda() {
        if (position.x() > 4) {
        position = position.left(1)
        }
    }
    
    method empujarDerecha() {
        if (position.x() < game.width() - 4) {
        position = position.right(1)
        }
    }
}

class Mandarina inherits PowerUp {
    override method image() = "mandarina.png"
    override method efectoDeColision() {
        //juego.sonarFruta() //ro
        cuidadores.aumentarVelocidad()
    }
}

class Calafate inherits PowerUp {
    override method image() = "calafate.png"
    override method efectoDeColision() {
        //juego.sonarFruta() //ro
        cuidadores.aumentarVelocidad()
    }
}

class Frutilla inherits PowerUp {
    override method image() = "frutilla.png"

    override method efectoDeColision() {
        cuidadores.aumentarVelocidad()
    }
}

class Corazon inherits PowerUp {
    override method image() = "corazon.png"
    override method efectoDeColision() {
        //juego.sonarCorazon() //ro
        juego.recuperarVida()
    }
}