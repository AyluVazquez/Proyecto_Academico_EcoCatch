import wollok.game.*

object juego {
  method start() {
    game.title("Test tamaños")
    game.height(14)
    game.width(32)

    game.addVisual(new TestVisual())
    game.start()
  }
}

class TestVisual {
  method image() = "test.png"
  method position() = new Position(x = 16, y = 7)
}

// Probar distintos tamaños cambiando game.height() y game.width()
//   game.height(14)  game.width(32)   → Facu lo ve chico
//   game.height(32)  game.width(64)
//   game.height(16)  game.width(32)   
//   game.height(20)  game.width(40)
//   etc.
