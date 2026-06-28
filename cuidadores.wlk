import wollok.game.*

object cuidadores {
    var property position = game.at(11, 0)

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
        if(self.puedeMoverALaIzquierda())
            position = position.left(1)
    }

    method moverALaDerecha() {
        if(self.puedeMoverALaDerecha())
            position = position.right(1)
    }
}