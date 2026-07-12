import wollok.game.*

object controlAudio {
    var musicaFondo = null
    
    // El volumen se maneja de 0 a 1
    var property volumenActual = 0.6 
    var property volumenPrevio = 0.6 

    // --- INICIALIZACIÓN ---
    method iniciar() {
        musicaFondo = game.sound("menu.mp3")
        musicaFondo.shouldLoop(true)
        musicaFondo.volume(volumenActual)
             
        // Espera a que el motor del juego esté listo para reproducir
        game.schedule(50, { musicaFondo.play() })
    }

    // --- EFECTO DE SONIDO (desplazar) ---
    method cambio() {
        game.sound("cambioBoton.mp3").play() 
    }

    // ---  EFECTO DE SONIDO (SELECCIÓN DE BOTÓN) ---
    method seleccion() {
        game.sound("seleccionBoton.mp3").play() 
    }

    // ---  EFECTO DE SONIDO (VICTORIA) ---
    method victoria() {
        game.sound("victoria.mp3").play() 
    }

    // ---  EFECTO DE SONIDO (DERROTA) ---
    method derrota() {
        game.sound("derrota.mp3").play() 
    }

    // --- EFECTO DE SONIDO (ATRAPAR OBJETO) ---
    method capturaAve() {
        game.sound("caca.mp3").play() 
    }
    
    method capturaFruta() {
        game.sound("frutas.mp3").play() 
    }

     method capturaCorazon() {
        game.sound("corazon.mp3").play() 
    }

    // ---  EFECTO DE SONIDO (VIENTO) ---
    method viento() {
        game.sound("viento.mp3").play() 
    }

    // --- CONTROL DE VOLUMEN (PASOS DE A 0.1) ---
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

// --- CONFIGURACIÓN DE TECLAS AUTOMÁTICA ---
    method configurarControles() {
        // Controles de volumen asignados a S (Subir) y B (Bajar)
        keyboard.s().onPressDo({ self.subirVolumen() })
        keyboard.b().onPressDo({ self.bajarVolumen() })
    }
}
