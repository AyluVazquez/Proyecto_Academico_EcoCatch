import wollok.game.*

object condor {
    var property position = game.at(20, 3)
    method image() = "condorOjoAbierto.png"
}

object flamenco {
    var property position = game.at(8, 6)
    method image() = "flamencoOjoAbierto.png"
}

object guacamayo {
    var property position = game.at(14, 8)
    method image() = "guacamayoOjoAbierto.png"
}

object colibri {
    var property position = game.at(15, 5)
    method image() = "colibriOjoAbierto.png"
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
