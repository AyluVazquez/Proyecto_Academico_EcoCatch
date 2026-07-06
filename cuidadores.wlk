import wollok.game.*

object cuidadores {
    var property position = game.at(12, 0)

    method image() {
        return "cuidadores.png"
    } 

    method puedeMoverALaIzquierda() {
        return position.x() > 0
    }

    method puedeMoverALaDerecha() {
        return position.x() < 22
    }

    method moverALaIzquierda() {
        if(self.puedeMoverALaIzquierda()) {
            position = position.left(2)
            redInvisible.moverALaIzquierda()
        }
    }

    method moverALaDerecha() {
        if(self.puedeMoverALaDerecha()) {
            position = position.right(2)
            redInvisible.moverALaDerecha()
        }
    }
}

object redInvisible {
    var property position = game.at(15, 0) 

    method image() = "invisible.png" 

    method moverALaIzquierda() {
        position = position.left(2)
    }

    method moverALaDerecha() {
        position = position.right(2)
    }
}
