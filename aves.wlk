import wollok.game.*
import cuidadores.*
import juego.*
import interfaces.*

class Ave {
    var property position
    var property estado = "OjoAbierto" 
    //const property sonidoGolpe = game.sound("sonidoAveMuerta.mp3") //ro
    
    method peso()
    method rareza() 
    method especie() 
    method alturaSuelo() 
    method alturaRed() 

    method image() = self.especie() + estado + ".png"

    method caer() {
        position = position.down(self.peso())
        
        if (not juego.intentarAtrapar(self)) {
            self.verificarSiTocoSuelo()
        }
    }

    method estaEnElSuelo() = position.y() <= self.alturaSuelo()

    method estaEnRangoDe(red) {
        return (position.x() - red.position().x()).abs() <= 2
    }

    method serAtrapada() {
        juego.removerAve(self)
        game.removeVisual(self)
        juego.registrarAveAtrapada()
    }

    method morirEnSuelo() {
        //sonidoGolpe.play() //ro
        self.estado("Muerto") 
        juego.removerAve(self) 
        juego.registrarAveCaida()
        game.schedule(700, {
            game.removeVisual(self)
        })
    }

    method verificarSiTocoSuelo() {
        if (self.estaEnElSuelo()) {
            position = game.at(position.x(), self.alturaSuelo())
            self.morirEnSuelo()
        }
    }

    method pestañear() {
        estado = if (estado == "OjoAbierto") "OjoCerrado" else "OjoAbierto"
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

class Condor inherits Ave {
    override method peso() = 3       
    override method rareza() = 2     
    override method especie() = "condor"
    override method alturaSuelo() = 0  
    override method alturaRed() = 0
}

class Guacamayo inherits Ave {
    override method peso() = 2     
    override method rareza() = 5     
    override method especie() = "guacamayo"
    override method alturaSuelo() = 0  
    override method alturaRed() = 0 
}

class Colibri inherits Ave {
    override method peso() = 1 
    override method rareza() = 6     
    override method especie() = "colibri" 
    override method alturaSuelo() = 0  
    override method alturaRed() = 0 
}

class Flamenco inherits Ave {
    override method peso() = 2 
    override method rareza() = 7     
    override method especie() = "flamenco" 
    override method alturaSuelo() = 0  
    override method alturaRed() = 0
}

class Coscoroba inherits Ave {
    override method peso() = 2 
    override method rareza() = 6
    override method especie() = "coscoroba" 
    override method alturaSuelo() = 0
    override method alturaRed() = 0
}

class Cardenal inherits Ave {
    override method peso() = 1 
    override method rareza() = 6
    override method especie() = "cardenal" 
    override method alturaSuelo() = 0
    override method alturaRed() = 0
}


object marcadorAves {
    var property position = game.at(22, 12) 
    var property image = "contadorAves0.png"

    method actualizar() {
        const numero = juego.avesAtrapadas().toString()
        if (juego.nivelActual() == 1) {
            image = "contadorAves" + numero + ".png"
        } else {
            image = "contadorAvesNivel2_" + numero + ".png"
        }
    }
}

object marcadorVidas {
    var property position = game.at(26, 12) 
    var property image = "contadorVidas5.png" 

    method actualizar() {
        image = "contadorVidas" + juego.vidas().toString() + ".png"
    }
}
