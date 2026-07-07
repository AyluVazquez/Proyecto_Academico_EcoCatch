import wollok.game.*
import cuidadores.*
import juego.*
import interfaces.*

class Ave {
    var property position
    var property estado = "OjoAbierto" 
    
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

    method empujarPorViento() {
        const dir = (0..1).anyOne() 
        if (dir == 0 and position.x() > 4) {
            position = position.left(1)
            const efectoViento = new Visual(image = "vientoIzquierda.png", position = position)
            game.addVisual(efectoViento)
            game.schedule(400, { game.removeVisual(efectoViento) })
        } 
        if (dir == 1 and position.x() < game.width() - 4) {
            position = position.right(1)
            const efectoViento = new Visual(image = "vientoDerecha.png", position = position)
            game.addVisual(efectoViento)
            game.schedule(400, { game.removeVisual(efectoViento) })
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
    override method peso() = 2 
    override method rareza() = 8     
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
    override method rareza() = 9
    override method especie() = "cardenal" 
    override method alturaSuelo() = 0
    override method alturaRed() = 0
}



//A los contadores los agregué para testear:
object contadorVidas {
    var property position = game.at(26, 12)
    method image() = "contadorVidas.png"
}

object contadorAves {
    var property position = game.at(22, 12)
    method image() = "contadorAves.png"
}
