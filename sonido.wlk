import wollok.game.*

object controlAudio {
    var musicaFondo = null
    
    var property volumenActual = 0.6 
    var property volumenPrevio = 0.6 


    method iniciar() {
        musicaFondo = game.sound("menu.mp3")
        musicaFondo.shouldLoop(true)
        musicaFondo.volume(volumenActual)
             
        game.schedule(50, { musicaFondo.play() })
    }

    method cambio() {
        game.sound("cambioBoton.mp3").play() 
    }

    method seleccion() {
        game.sound("seleccionBoton.mp3").play() 
    }

    method victoria() {
        game.sound("victoria.mp3").play() 
    }

    method derrota() {
        game.sound("derrota.mp3").play() 
    }

    method capturaAve() {
        game.sound("caca.mp3").play() 
    }
    
    method capturaFruta() {
        game.sound("frutas.mp3").play() 
    }

     method capturaCorazon() {
        game.sound("corazon.mp3").play() 
    }

    method viento() {
        game.sound("viento.mp3").play() 
    }

    method subirVolumen() {
        volumenActual = (volumenActual + 0.1).min(1.0)
        self.aplicarVolumen(volumenActual)
    }

    method bajarVolumen() {
        volumenActual = (volumenActual - 0.1).max(0.0)
        self.aplicarVolumen(volumenActual)
    }

    method aplicarVolumen(valor) {
        if (musicaFondo != null) {
            musicaFondo.volume(valor)
        }
    }

}
