import wollok.game.*
import cuidadores.*
import juego.*

class Obstaculo {
    var property position
    method image()
    method caer() {
        position = position.down()
        self.verificarSiTocoSuelo()
    }
    method verificarSiTocoSuelo() {
        if (position.y() <= 0) {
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