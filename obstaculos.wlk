import wollok.game.*
import cuidadores.*
import juego.*

class Obstaculo {
    var property position
    const property sonidoCaca = game.sound("caca.mp3") //ro
    method image()
    method caer() {
        position = position.down()
        self.verificarSiTocoSuelo()
    }
    method verificarSiTocoSuelo() {
        if (position.y() <= 0) {
        sonidoCaca.play() //ro   
        juego.removerCaca(self)
        }
    }
    method efectoDeColision() {}
}

class Caca1 inherits Obstaculo {
   override method image() = "caca1.png"
   override method efectoDeColision() {
        cuidadores.reducirVelocidad()
    }
}

class Caca2 inherits Obstaculo {
    override method image() = "caca2.png"
    override method efectoDeColision() {
        cuidadores.reducirVelocidad()
    }
}