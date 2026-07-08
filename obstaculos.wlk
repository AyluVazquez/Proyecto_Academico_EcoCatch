import wollok.game.*
import cuidadores.*
import juego.*
import interfaces.*

class Obstaculo {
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
        juego.removerObstaculo(self)
        }
    }
    method efectoDeColision() {
        cuidadores.reducirVelocidad()
    }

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

class Caca1 inherits Obstaculo {
   override method image() = "caca1.png"
}

class Caca2 inherits Obstaculo {
    override method image() = "caca2.png"
}

class Caca3 inherits Obstaculo {
    override method image() = "caca3.png"
}