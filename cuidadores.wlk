import wollok.game.*

object cuidadores {
    var property position = game.at(12, 0)
    var velocidad = 2
    

    method velocidad() = velocidad

    method image() {
        return "cuidadores.png"
    } 

    method puedeMoverALaIzquierda(salto) {
        return (position.x() - salto) >= 0
    }

    method puedeMoverALaDerecha(salto) {
        return (position.x() + salto) <= 22 
    }

    method moverALaIzquierda() {
        if(self.puedeMoverALaIzquierda(velocidad)) { 
            position = position.left(velocidad)
        } else {
            position = game.at(0, position.y())
        }
    }

    method moverALaDerecha() {
        if(self.puedeMoverALaDerecha(velocidad)) { 
            position = position.right(velocidad)
        } else {
            position = game.at(22, position.y())
        }
    }
    

    method aumentarVelocidad() {
        velocidad = 3
        game.schedule(3000, {velocidad = 2})
    }

    method reducirVelocidad() {
        velocidad = 1
        game.schedule(3000, {velocidad = 2})
    }
}

object redInvisible {
    
    method position() {
        return game.at(cuidadores.position().x(), 0)
    }
    method image() = "invisible.png" 

    method moverALaIzquierda() {}

    method moverALaDerecha() {}
}
