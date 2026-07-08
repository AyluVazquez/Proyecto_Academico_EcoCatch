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
    const property sonidoFruta = game.sound("fruta.mp3") //ro
    override method image() = "mandarina.png"
    override method efectoDeColision() {
        sonidoFruta.play() //ro
        cuidadores.aumentarVelocidad()
    }
}

class Calafate inherits PowerUp {
    const property sonidoFruta = game.sound("fruta.mp3") //ro
    override method image() = "calafate.png"
    override method efectoDeColision() {
        sonidoFruta.play() //ro
        cuidadores.aumentarVelocidad()
    }
}

class Corazon inherits PowerUp {
    const property sonidoCorazon = game.sound("corazon.mp3") //ro
    override method image() = "corazon.png"
    override method efectoDeColision() {
        sonidoCorazon.play() //ro
        juego.recuperarVida()
    }
}