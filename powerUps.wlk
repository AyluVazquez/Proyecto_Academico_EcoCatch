import wollok.game.*
import cuidadores.*
import juego.*

class PowerUp {
    var property position
    method image()
    method caer() {
        position = position.down()
        self.verificarSiTocoSuelo()
    }
    method verificarSiTocoSuelo() {
        if (position.y() <= 0) {
        juego.removerPowerUp(self)
         }
    }
    method efectoDeColision() {}
}

class Mandarina inherits PowerUp {
    override method image() = "mandarina.png"
    override method efectoDeColision() {
        cuidadores.aumentarVelocidad()
    }
}

class Calafate inherits PowerUp {
    override method image() = "calafate.png"
    override method efectoDeColision() {
        cuidadores.aumentarVelocidad()
    }
}

class Corazon inherits PowerUp {
    override method image() = "corazon.png"
    override method efectoDeColision() {
        juego.recuperarVida()
    }
}