import wollok.game.*
import juego.*
import cuidadores.*
import sonido.*

class ObjetoQueCae {
    var property position

    method image()
    method remover()
    method efectoDeColision()

    method caer() {
        position = position.down(1)
        self.verificarSiTocoSuelo()
    }
    method verificarSiTocoSuelo() {
        if (position.y() <= 0) {
        if ((position.x() - redInvisible.position().x()).abs() <= 4) {
            self.efectoDeColision()
        }
        self.remover()
        }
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


class PowerUp inherits ObjetoQueCae{
    override method remover() {
        juego.removerPowerUp(self)
    }
}

class Mandarina inherits PowerUp {
    override method image() = "mandarina.png"
    override method efectoDeColision() {
        controlAudio.capturaFruta()//ro 
        cuidadores.aumentarVelocidad()
    }
}

class Calafate inherits PowerUp {
    override method image() = "calafate.png"
    override method efectoDeColision() {
        controlAudio.capturaFruta()//ro
        cuidadores.aumentarVelocidad()
    }
}

class Frutilla inherits PowerUp {
    override method image() = "frutilla.png"
    override method efectoDeColision() {
        controlAudio.capturaFruta()//ro
        cuidadores.aumentarVelocidad()
    }
}

class Corazon inherits PowerUp {
    override method image() = "corazon.png"
    override method efectoDeColision() {
        controlAudio.capturaCorazon()//ro     
        juego.recuperarVida()
    }
}


class Obstaculo inherits ObjetoQueCae{
    override method remover() {
        juego.removerObstaculo(self)
    }
    override method efectoDeColision() {
        cuidadores.reducirVelocidad()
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