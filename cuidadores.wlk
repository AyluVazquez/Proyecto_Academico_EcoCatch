import wollok.game.*

object cuidadores {
    var property position = game.at(12, 0)
    var velocidad = 2
    

    method velocidad() = velocidad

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
            // game.sound("movimientoCuidador.mp3").play()
            
            position = position.left(velocidad)
            redInvisible.moverALaIzquierda()
        }
    

    method moverALaDerecha() {
        if(self.puedeMoverALaDerecha()) 
        //      game.sound("movimientoCuidador.mp3").play()
            
            position = position.right(velocidad)
            redInvisible.moverALaDerecha()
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
    var property position = game.at(15, 0) 

    method image() = "invisible.png" 

    method moverALaIzquierda() {
        position = position.left(cuidadores.velocidad())
    }

    method moverALaDerecha() {
        position = position.right(cuidadores.velocidad())
    }
}
