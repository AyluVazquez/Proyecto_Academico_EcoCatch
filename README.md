# EcoCatch: Rescate en el Ecoparque


# Historia del Juego
Un día cualquiera en el Ecoparque de Buenos Aires, mientras el equipo de cuidadores realizaba tareas de mantenimiento en el sector de rehabilitación, un grupo de aves aprovechó un descuido y lograron escapar volando por todo el parque. 
Como parte del equipo de cuidadores, tu misión es reaccionar rápido: con la red de rescate tendrás que correr a lo largo del sendero para atraparlas en el aire antes de que toquen el suelo. ¡Hay que salvarlas a todas para que puedan volver sanas y salvas a sus nidos!


## Equipo de desarrollo

- Attanasio Facundo Ariel
- Vazquez Aylén Adriana
- Maceiro Milagros Jasmín
- Suarez Rocío Guadalupe
- Bistuer Nicolás Ariel


## Capturas

![alt text](image.png)
![alt text](image-1.png)
![alt text](image-2.png)
![alt text](image-3.png)
![alt text](image-4.png)
![alt text](image-5.png)
![alt text](image-6.png)
![alt text](image-7.png)

## Reglas de Juego / Instrucciones

### Mecánicas del Juego y Controles

Movimiento Horizontal: El jugador controla al equipo de cuidadores que sostiene la red. El movimiento es puramente de izquierda a derecha sobre el sendero recto inferior de la pantalla para garantizar que los personajes se desplacen de forma lineal.

Flecha Izquierda (←): Mover a los cuidadores hacia la izquierda.

Flecha Derecha (→): Mover a los cuidadores hacia la derecha.

Sistema de Vidas (Salud): Se comienza con 5 vidas (representadas por corazones). Cada vez que un ave toca el suelo, se pierde una vida. Si el contador llega a cero, es Game Over.

Frecuencia de Aparición (Spawn Rate): Los objetos caen desde posiciones X aleatorias en el cielo. Las aves comunes aparecen seguido, mientras que las especies en peligro de extinción aparecen muy cada tanto.

## Elementos del Juego y Sistema de Puntuación

El juego cuenta con un set de assets interactivos:

Aves para Rescatar:

Cóndor andino (Vultur gryphus): Rareza alta. Cae rápido por su peso, pero rescatarlo otorga el máximo puntaje.

Guacamayo Rojo: Rareza alta. Su aparición es rarísima y cae con una trayectoria veloz.

Picaflor verde (Chlorostilbon lucidus): Dificultad alta. Su caída es rápida y errática, exigiendo muchos reflejos.

Flamenco Austral: Rareza común. Cae a una velocidad estándar y constante para mantener el ritmo del juego.

Coscoroba (Coscoroba coscoroba): Rareza común. Al igual que el Flamenco Austral, mantiene una velocidad estándar y constante en su descenso.

Cardenal común (Paroaria coronata): Dificultad alta. Comparte la mecánica del Picaflor verde, presentando un comportamiento de caída rápido y movimientos imprevistos que ponen a prueba la velocidad de reacción del jugador.

### Obstáculos y Power-ups:

Caca de Ave (Obstáculo): Cae del cielo de forma aleatoria. Si toca la red, reduce temporalmente la velocidad de movimiento de los cuidadores por 3 segundos.

Fruta (Velocidad): Al ser atrapada, anula el efecto de la caca y otorga un aumento temporal de velocidad (speed-boost).

Corazón (Vida): Aparece de forma muy limitada y sirve para recuperar una de las vidas perdidas.


## División de Tareas 

Vazquez Aylén: Movimientos, interfaces y arte del juego.

* Implementar el movimiento horizontal de los cuidadores
* ⁠Implementar las interfaces del juego:

             • Menú

             • Pantallas del juego

             • Contador de aves

* Implementar Aves faltantes para el segundo nivel.

* Diseñar y organizar los assets del juego:

             • Sprites

             • Fondos del juego

             • Elementos visuales e UI/UX


Attanasio Facundo: Mecánicas de aves, interfaces de usuario

* Crear la súper clase de Aves y sus subclases de especies
* Implementar los comportamientos:

             • Velocidad de caída

             • Dificultad

* Aporte de interfaces de usuario:

            • Implementar el contador de vidas

            • Implementar los menús faltantes de morir, ganar


Maceiro Milagros: Obstáculos y Power-ups 

* Crear la superclase ObjetoQueCae con las clases PowerUp y Obstáculo y sus respectivas subclases.
* Implementar el spawn, la caída, la eliminación y efecto del viento de obstáculos y power-ups.
* Configurar una mayor frecuencia de aparición de power-ups en el nivel 2.
* Implementar los efectos de colisión mediante polimorfismo:

            • Reducción temporal de velocidad.

            • Aumento temporal de velocidad.
            
            • Recuperación de vidas.


Suarez Rocío: Sonido del juego.

* Agregar sonidos del juego



Bistuer Nicolas: Nivel 2 y viento en el juego.

* Implementar el nivel 2 donde aumenta la cantidad de aves a rescatar y la velocidad de caida de las aves.
* Implementar el viento como comportamiento:

             • Desplazamiento de la aves hacia la izquierda o derecha aleatoriamente, aumentando la dificultad.

## Otros

- Objetos I - Comisión 5
- Versión de wollok: 1.0.3
- Una vez terminado, no tenemos problemas en que el repositorio sea público.