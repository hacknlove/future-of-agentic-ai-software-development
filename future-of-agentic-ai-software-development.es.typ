// fonts
#let body-font = "Special Elite"
#let header-font = "DejaVu Sans"
#let monospace-font = ("Liberation Mono", "Consolas", "Courier New")

// colors
#let c-paper = rgb("#f3eed1")
#let c-ink = rgb("#1a1f1c")
#let c-pip = rgb("#1f7a3d")
#let c-muted = rgb("#3a403c")
#let c-rule = rgb(26, 31, 28, 64)   // approx 0.25 alpha
#let c-panel = rgb(31, 122, 61, 20) // approx 0.08 alpha
#let c-stamp = rgb(242, 193, 78, 50) // approx 0.2 alpha

#set page(
  paper: "a4",
  margin: (x: 18mm, top: 18mm, bottom: 20mm),
  fill: c-paper,
)

// Strong text styling (since Special Elite lacks bold)
#show strong: set text(font: header-font, weight: "bold")

#set text(
  font: body-font,
  fill: c-ink,
  size: 11.5pt,
)

#set par(
  leading: 0.8em,
  justify: true,
)

// Link styling
#show link: it => {
  set text(fill: c-pip)
  underline(stroke: (thickness: 1pt, dash: "dotted", paint: c-pip.lighten(40%)), it)
}

// Heading styling
#show heading.where(level: 1): it => {
  set text(font: header-font, size: 28pt, weight: "regular", spacing: 0.06em, hyphenate: false)
  show " ": h(0.35em)
  set align(center)
  block(
    width: 100%,
    stroke: (bottom: 2pt + c-pip),
    inset: (bottom: 0.35em),
    below: 0.45em,
    above: 1.2em,
    upper(it.body)
  )
}

#show heading.where(level: 2): it => {
  set text(font: header-font, size: 18pt, weight: "regular", spacing: 0.06em, hyphenate: false)
  show " ": h(0.35em)
  block(
    width: 100%,
    stroke: (left: 6pt + c-pip),
    inset: (left: 10pt),
    below: 0.8em,
    above: 1.2em,
    upper(it.body)
  )
}

#show heading.where(level: 3): it => {
  set text(font: header-font, size: 14pt, fill: c-muted, weight: "regular", spacing: 0.06em, hyphenate: false)
  show " ": h(0.35em)
  block(
    below: 0.8em,
    above: 1.2em,
    upper(it.body)
  )
}

// Blockquote styling
#let blockquote(body) = {
  block(
    fill: c-panel,
    stroke: (left: 6pt + c-pip),
    inset: (x: 0.9em, y: 0.8em),
    outset: 0pt,
    width: 100%,
    above: 1em,
    below: 1em,
    body
  )
}

// Image styling
#show image: it => {
  align(center, block(
    fill: rgb(0, 0, 0, 5), // very transparent black
    stroke: 1pt + c-rule,
    inset: 6pt,
    above: 1.5em,
    below: 1.5em,
    it
  ))
}

// Content

// Content


= El futuro del desarrollo de software agéntico

#image("./images/header.jpg")

No podemos dar forma al futuro sin antes entender el pasado y el presente.

Así que empecemos por ver cómo era el desarrollo de software antes de la IA.

== Antes de la IA

=== Panorama general

1. El equipo de producto analiza el mercado y le dice a los desarrolladores qué construir.
2. Los desarrolladores lo construyen y lo despliegan.
3. Repetir.
#pagebreak()

=== Equipo de Producto (baja resolución)

1. Producto selecciona y sintetiza información del mercado en ideas que luego se priorizan.
2. Las ideas ganadoras se refinan con más información y, eventualmente, se descartan, se posponen o se envían a desarrollo.
3. Antes de enviar trabajo a desarrollo, el equipo de producto crea especificaciones detalladas de lo que se necesita construir, incluyendo lo justo del "por qué" como contexto. Esto permite un bucle de retroalimentación productivo entre la intención del producto y las restricciones de ingeniería.

#image("./images/before-ai-big-picture.jpg")
#pagebreak()
=== Equipo Técnico

1. La gestión de proyectos lleva el seguimiento de lo que se necesita construir.
2. Hay un paso de planificación para refinar la información y hacerla accionable.
3. Un desarrollador itera sobre una tarea hasta que cree que está lista para pasar al siguiente paso.
4. Otros desarrolladores la revisan y dan retroalimentación; puede ser necesaria más iteración.
5. El código se despliega a un entorno de staging.
6. QA prueba el código, reporta bugs y actualiza el estado de la tarea, dejándola lista para producción o devolviendo los bugs a los desarrolladores.

#image("./images/before-ai-technical-team.jpg")
#pagebreak()
== Con IA (estado actual)

=== Panorama general

A nivel general, la IA es en gran medida transparente. No cambia el aspecto del proceso global ni cómo interactúan los equipos: cada equipo sigue haciendo su propio trabajo, y la IA es simplemente una herramienta que puede utilizarse internamente.

El equipo de producto puede o no usar IA para analizar datos de mercado y generar ideas. Quizá las ideas lleguen más rápido o los documentos sean más detallados, pero desde fuera sigue sin notarse realmente.

Lo mismo ocurre con el desarrollo: la IA puede generar código, pero externamente el proceso se ve idéntico. Puede ser más rápido, pero en esencia no cambia.

La IA no cambia cómo trabajan entre sí los equipos de producto y desarrollo, con una excepción que veremos en la siguiente sección.

=== Equipo de Producto (la excepción)

Este documento se centra en la parte de desarrollo, así que no entraremos en detalle sobre cómo los equipos de producto usan la IA internamente. Esta sección solo destacará una excepción que merece la pena mencionar porque cambia una de las formas en que producto y desarrollo colaboran.

La IA ayuda a los equipos de producto a generar prototipos funcionales más ricos (a veces incluso MVPs). Los usan internamente para iterar y validar ideas y, lo que es más importante, para compartirlos con el equipo de desarrollo.

Una imagen vale más que mil palabras, y un prototipo funcional vale más que un millón.

#image("./images/now-big-picture.jpg")
#pagebreak()
=== Equipo técnico

Dentro del equipo técnico, se mantiene el mismo patrón: la IA es en gran medida transparente. No cambia el flujo de trabajo global, pero sí ayuda a las personas a avanzar más rápido.

1. La persona desarrolladora que refina tickets puede usar IA para aclarar requisitos y concretar la descripción.
2. La persona desarrolladora que implementa la tarea puede usar IA para escribir código, tests y documentación.
3. Quienes revisan pueden usar IA para hacer una comprobación de cordura de los cambios y detectar problemas antes.
4. QA puede usar IA para automatizar partes de la creación y ejecución de pruebas.

La mayor parte de esta ayuda ocurre “por persona” y no cambia de forma fundamental cómo se coordina el equipo.

Esta transparencia no es solo hacia el exterior, sino también dentro del propio equipo, lo que evita que la IA se convierta en un participante de primera clase en el flujo de trabajo.

Una excepción destacable es la revisión de código: el feedback de la IA a menudo vive en un lugar compartido que todo el mundo puede leer, convirtiéndolo en un artefacto compartido en lugar de ayuda privada.

#image("./images/now-technical-team.jpg")
#pagebreak()
== ¿Qué falta?

La IA ya cambia lo que una sola persona puede entregar. Pero en proyectos grandes, el impacto sigue siendo mayormente local: los individuos avanzan más rápido mientras el equipo sigue coordinándose de la misma manera.

Lo que falta es diseño del flujo de trabajo a nivel de equipo: responsables explícitos, artefactos compartidos, puertas claras y rutas de escalamiento. Sin eso, la IA acelera sobre todo a los individuos mientras el equipo sigue atascado con los mismos cuellos de botella en revisión y la misma falta de claridad sobre la responsabilidad.

Dos mecanismos simples hacen la mayor parte del trabajo:

- *Reglas de enrutamiento*: quién inicia el trabajo y cómo se transfiere (humano vs. agente vs. híbrido).
- *Superficies compartidas*: dónde aterrizan los artefactos para que sean visibles y revisables dentro de la gobernanza existente (tickets, PR, CI, docs).

Un agente de fase es simplemente un agente especializado en una etapa del flujo de trabajo (revisión, triage de CI, QA) y que publica su resultado en esas superficies compartidas.

Así es como se ve esto en la práctica.

Ejemplo: se crea un ticket con criterios de aceptación y una etiqueta de riesgo aproximada (bajo/medio/alto). Por defecto, un agente propone un plan y abre un PR pequeño vinculado al ticket. Una persona revisora se centra en los trade-offs, el alcance y los modos de fallo; para trabajo de alto riesgo, la regla por defecto es simple: no se hace merge sin aprobación humana explícita. Cuando CI falla, el fallo se resume directamente en el PR. Según el riesgo, o bien una persona propietaria de extremo a extremo lo lleva hasta el final, o bien la persona propietaria de la fase se hace cargo del siguiente paso.

== Dónde está ocurriendo la adopción

La transición ya está en marcha, pero avanza por dos vías de adopción.

Vía 1 (constructores en solitario): velocidad.

Quienes adoptan primero son, de forma desproporcionada, personas que experimentan por su cuenta. Optimizan para el *tiempo hasta entregar*, así que las herramientas más demandadas son las que ayudan a cerrar un bucle de extremo a extremo: idea → plan → código → tests → pull request (o equivalente) → despliegue.

Esta **tracción de mercado no es prueba de optimalidad**. Es prueba de demanda: quienes adoptan primero compran lo que colapsa el bucle más rápido.

Vía 2 (equipos): gobernanza y capacidad de compartir.

Los equipos no pueden optimizar solo para la velocidad. También optimizan para auditabilidad, entendimiento compartido y control del radio de impacto, por eso la adopción suele favorecer herramientas que preservan la responsabilidad y encajan en las estructuras de aprobación existentes.

La división no es limpia. Las personas también usan agentes de fase, y los equipos también construyen bucles de extremo a extremo. La diferencia está en lo que cada entorno optimiza por defecto.

Un patrón útil son los agentes específicos por fase, que se insertan en un flujo de trabajo existente y dejan artefactos auditables:

- **Agente de revisión de PR:** deja comentarios de revisión y parches sugeridos directamente en el pull request.
- **Agente de triage de CI:** convierte logs fallidos en un diagnóstico breve y acciones siguientes, publicados en el PR o en el ticket.
- **Agente de QA:** convierte criterios de aceptación en escenarios/tests ejecutables, enlazados de vuelta al ticket.

Así obtenemos un presente híbrido: bucles de agentes de extremo a extremo para ganar velocidad en trabajo de bajo riesgo, y agentes específicos por fase para la coordinación.

El siguiente paso no es un gran salto único hacia la automatización total. Es ampliar el conjunto de opciones de enrutamiento que los equipos pueden tratar como normales sin aumentar el riesgo operativo; por ejemplo, borradores agent-first permitidos solo para cambios de bajo riesgo, o solo dentro de un conjunto acotado de archivos.

En las siguientes secciones describiremos un estado objetivo que ya podemos empezar a construir, y cómo dos modos operativos pueden coexistir según el riesgo, el tipo de trabajo y la cultura del equipo.

== El futuro de la IA en el desarrollo de software

Este capítulo describe ese estado objetivo con más detalle.

=== Visión general

Hasta ahora, la IA aparece sobre todo como una herramienta personal. Los equipos siguen operando de la misma manera, pero las contribuciones individuales avanzan más rápido.

Esto crea un estado intermedio: la IA existe, pero a menudo se queda "detrás" de una persona. El trabajo sigue pasando primero por humanos, y la IA se incorpora para tareas específicas, por lo general fuera del flujo de trabajo compartido del equipo.

#image("./images/current-team-work.jpg", width: 75%)
#pagebreak()
En la visión hacia la que estamos construyendo, el enrutamiento no cambia de liderado por humanos a liderado por agentes de una sola vez. Los equipos van agregando gradualmente nuevas rutas por defecto en las que puedan confiar: agente primero para algunas clases de trabajo, humano primero para otras, e híbrido por diseño para el resto.

Más tareas empiezan con un agente, pero no desaparecen en una caja negra. Producen artefactos intermedios revisables (planes, diffs, pruebas, informes). Los humanos intervienen para marcar la dirección, hacer concesiones y asumir la responsabilidad, especialmente cuando el trabajo es novedoso, ambiguo o de alto riesgo.

El cambio es menos "los humanos dejan de editar" y más "los humanos dejan de empezar desde páginas en blanco".

#blockquote[
  *Agente asignado al ticket*
  
  En cuanto un ticket entra en el sistema de gestión de proyectos, un agente de IA se hace cargo. Ese agente del ticket se mantiene con el ticket durante todo su ciclo de vida, conservando el contexto y coordinando el trabajo entre humanos y agentes especialistas según sea necesario.
]

El objetivo no es cero trabajo manual. Es automatización por defecto con puntos de control y anulaciones explícitas.

El rol humano es guiar, supervisar y refinar el trabajo realizado por agentes de IA.

#image("./images/future-team-work.jpg", width: 75%)
#pagebreak()

=== Dos modos operativos: responsables E2E vs responsables por fase

Estos modos coexisten. La diferencia está en dónde trazas el límite de la responsabilidad: en el ticket o en la fase.

1. *Responsables E2E (modo velocidad)*
   - Una persona es responsable del resultado del ticket de principio a fin.
   - Coordina agentes para llevar el trabajo desde la idea hasta el despliegue.
   - Ideal para: cambios pequeños, requisitos claros, riesgo bajo a medio.

2. *Responsables por fase (modo fiabilidad)*
   - La responsabilidad se divide por fases del flujo de trabajo (especificación, implementación, revisión, QA, lanzamiento).
   - Cada responsable de fase usa agentes especializados para maximizar la calidad y la consistencia en su carril.
   - Mejor para: sistemas de alto riesgo, entornos regulados, equipos grandes, bases de código de larga vida.

== Equipo de producto

#blockquote[
  El refinamiento final y el bucle de retroalimentación con ingeniería ocurren a través del agente de tickets (o en paralelo a él).
  
  Ambos equipos pueden interactuar con el agente de tickets —y entre sí a través del ticket— para aclarar preguntas, proponer alternativas y negociar compromisos.
]

La salida del equipo de producto ya no es solo una especificación estática. También es un agente de tickets cuyo contexto incluye el razonamiento detrás de las decisiones, las restricciones consideradas y las preguntas abiertas que aún quedan. Ese contexto se construye mientras se usa el agente para producir la descripción de un ticket con un objetivo claro, contexto relevante, requisitos explícitos y criterios de aceptación concretos.

#image("./images/future-big-picture.jpg")
#pagebreak()
== Equipo técnico

*Objetivos:*

- *Contexto compartido*: agentes compartidos con contexto compartido reducen la falta de comunicación y la desalineación.
- *Visibilidad*: los revisores pueden ver qué ocurrió antes (y por qué) e iterar directamente con los agentes relevantes.
- *Ahorro de tiempo humano*: las acciones y revisiones con humano en el bucle se enfocan en el juicio y la toma de decisiones de alto nivel, después de que un agente haya verificado la salida previa.

*Flujo de trabajo:*

#blockquote[
  1. Se asigna a un desarrollador como responsable del ticket y es responsable de él de punta a punta (progreso, coordinación y la decisión final de publicar).
  2. El desarrollador se asegura de que el ticket esté “listo para ejecutar”: objetivo claro, contexto relevante, requisitos explícitos, criterios de aceptación concretos y cualquier restricción o dependencia conocida.
  3. En un paso con humano en el bucle, el desarrollador trabaja con el agente de tickets para producir un plan de implementación, añadir el contexto técnico faltante (restricciones, compromisos, guardarraíles) y dividir el trabajo en subtareas cuando sea útil.
  4. En un paso autónomo, el agente de tickets crea agentes especialistas (implementación, revisión, lanzamiento, QA) para ejecutar el plan y abrir un pull request con código, pruebas y documentación, con el objetivo de cumplir los criterios de aceptación.
  5. El desarrollador revisa la salida, ejecuta builds/pruebas e itera con el agente de tickets hasta que el cambio esté listo para la revisión del equipo humano.
  6. Un agente especialista revisor realiza una pasada completa (revisión de código más verificaciones automatizadas) y expone preocupaciones, iterando con los agentes especialistas relevantes según sea necesario.
  7. El equipo revisa el cambio, aporta feedback y solicita iteraciones según sea necesario (al agente especialista revisor, al agente de tickets o directamente al desarrollador, según la naturaleza del feedback).
  8. Una vez aprobado, un agente especialista de lanzamiento/orquestación despliega a staging, genera una build lista para QA e inicia un agente especialista de QA.
  9. El agente especialista de QA genera y ejecuta pruebas basadas en los criterios de aceptación y en los cambios reales del código, proponiendo casos borde adicionales.
  10. El equipo de QA valida el cambio, guiando al agente especialista de QA hacia más escenarios y realizando pruebas manuales cuando sea necesario.
  11. Una vez que todo está en verde, el desarrollador despliega a producción, y el agente se queda vigilando por un periodo de tiempo, monitoreando logs y métricas clave y escalando cualquier cosa inusual al desarrollador para investigación y acción.
]
#pagebreak()
*Sobre la visibilidad:*

El ticket se convierte en la fuente de verdad y el hub de comunicación durante todo el proceso. Los agentes a nivel de flujo de trabajo y los humanos se coordinan a través de él, y los artefactos clave (planes, código, pruebas, informes) se adjuntan para visibilidad y trazabilidad.

Los agentes personales, no orientados al flujo (los que un desarrollador podría usar en privado) aún pueden beneficiarse del contexto compartido, pero por defecto no deberían volcar información de vuelta al ticket.

A este nivel de alcance, a menudo es mejor que las herramientas personales se mantengan transparentes que introducir visibilidad no solicitada sobre los internos del trabajo individual. La mayoría de las veces, ese tipo de datos solo añade ruido y confusión para los agentes a nivel de flujo de trabajo.

Perseguir ese tipo de visibilidad puede convertirse fácilmente en microgestión en lugar de coordinación.

#image("./images/future-workflow.jpg")

== Roles y habilidades técnicas para el futuro

Más que nunca, ser técnico no consiste principalmente en escribir código. Consiste en entender la tecnología lo suficiente como para tomar buenas decisiones y comunicar esas decisiones de manera efectiva a otros (incluidos los agentes de IA).

No se trata de producir personalmente cada entregable final. Se trata de entender el proceso, los compromisos y las implicaciones de cada decisión.

Los agentes aún carecen de memoria duradera a largo plazo, y no aprenden de forma continua a partir de la experiencia vivida de tu organización del mismo modo que lo hacen los humanos. Los humanos pueden incorporar experiencias a su modelo mental sin tener que cargar con todo en una ventana de contexto.

Eso significa que los humanos siguen siendo responsables de sostener el contexto a largo plazo y la visión de conjunto, y de mantener la dirección alineada con la visión y los objetivos.

Cuanto más rápido nos movemos, más importante se vuelve pilotar bien, y tenemos que hacerlo juntos como equipo.

#image("./images/final.jpg")

== Resumen

- *Integración en el equipo:* El mayor valor de la IA se desbloquea cuando se convierte en un participante de primera clase en los flujos de trabajo del equipo, no solo en una herramienta personal.
- *Contexto compartido:* El apoyo individual de la IA sigue siendo valioso, pero es muchísimo más potente cuando está conectado a un estado compartido del proyecto.
- *Rol humano:* Evolucionamos de implementadores puros a arquitectos: guiando, supervisando y refinando la salida de agentes autónomos.
- *Enfoque estratégico:* La IA se hace cargo de la ejecución y la coordinación, liberando a los humanos para enfocarse en el juicio, la estrategia y la innovación.

== Visión

Este documento describe un plano para el futuro de nuestras prácticas de desarrollo. Es una invitación a construir flujos de trabajo que aprovechen la IA agéntica a su máximo potencial.

Espero que esta visión alinee nuestra dirección estratégica y detone las conversaciones correctas para el camino por delante.

#align(center, block(
  fill: c-stamp,
  inset: 1.5em,
  radius: 3pt,
  rotate(
    -2deg,
    [
      #set text(font: header-font, weight: "bold", fill: c-ink)
      Antonio Fernández Porrúa \
      #set text(font: "Special Elite", weight: "regular", size: 0.9em)
      antonio.porrua\@kodify.io
    ]
  )
))
