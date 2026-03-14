# El futuro del desarrollo agentico (sin hype)

La IA ya está cambiando lo que una sola persona puede construir.

Lo que *todavía no* ha cambiado (en la mayoría de equipos) es **cómo coordinamos**: los tickets pasan de mano en mano, el contexto se pierde, y el verdadero cuello de botella sigue siendo la latencia de revisión, la propiedad difusa y el riesgo operativo.

He escrito un dossier corto sobre qué creo que falta, qué patrones de adopción están apareciendo de verdad, y cómo es un workflow “agentico” creíble cuando tratas la fiabilidad y la responsabilidad como restricciones de primer nivel.

Si alguna vez has sentido la brecha entre “los LLMs me hacen más rápido” y “nuestro equipo se mueve igual”, esto es para ti.

---

## La tesis

Hoy, gran parte del impacto de la IA es **local** (por persona). Un desarrollador escribe más rápido. Un revisor detecta problemas antes. QA genera casos de prueba más rápido.

Pero los equipos no necesitan solo más tecleo — necesitan un workflow en el que los outputs de la IA sean:

- **visibles** (todos saben qué pasó)
- **revisables** (se puede aprobar o bloquear)
- **auditables** (se puede trazar cómo se llegó a una decisión)
- **acotados** (control del radio de explosión)

Esa capa que falta es el **diseño del workflow**.

---

## Un marco pequeño que explica mucho

Dos mecanismos hacen la mayor parte del trabajo:

1) **Reglas de enrutado (routing)**
Quién empieza el trabajo por defecto (humano vs agente vs híbrido) y cómo funcionan los handoffs/escalados.

2) **Superficies compartidas (shared surfaces)**
Dónde aterrizan los artefactos para que el equipo los vea, los revise y pueda construir encima *dentro de la gobernanza existente* (tickets, PRs, informes de CI, docs).

Suena abstracto, pero en realidad son preguntas muy prácticas:

- Cuando entra un ticket, ¿quién lo toca primero?
- Cuando un agente produce algo, ¿dónde aparece para que el equipo confíe en ello?

---

## Un ejemplo pequeño (sin spoilers)

Se crea un ticket con criterios de aceptación y una etiqueta de riesgo aproximada (bajo/medio/alto).

- Por defecto, un agente propone un plan y abre un PR pequeño enlazado al ticket.
- Un revisor humano se centra en trade-offs, alcance y modos de fallo.
- Para trabajo de alto riesgo, hay una regla por defecto: **no se mergea sin una aprobación humana explícita**.
- Si falla CI, el fallo se resume directamente en el PR para que el siguiente paso sea obvio.

Nada mágico aquí — solo defaults que preservan velocidad *y* control.

---

## Por qué las herramientas están evolucionando así

La adopción actual se mueve a lo largo de dos caminos que se solapan:

- **Los solistas tiran hacia loops end-to-end** (idea → plan → código → tests → PR/deploy) porque optimizan time-to-ship.
- **Los equipos tiran hacia agentes de fase** (review, CI triage, QA) porque optimizan responsabilidad y compartibilidad.

La separación no es limpia — los equipos también construyen loops E2E, y los individuos también usan agentes por fase — pero los *defaults* son distintos.

---

## Lee el dossier completo (PDF)

El PDF es la versión completa: desarrolla el argumento con detalle y lo conecta con realidades de producto, ingeniería, revisión, QA, release y on-call.

Descarga:
- **PDF (GitHub Release):** <RELEASE_URL>

Qué incluye (alto nivel):
- Una transición “how it’s going” aterrizada (qué es real vs qué se demanda)
- El workflow objetivo como modelo operativo (no como ciencia ficción)
- Dos modos de operación que coexisten según el tipo de trabajo y la cultura
- Por qué esto va de *superficies de workflow*, no de magia de prompts

---

Si lo lees y no estás de acuerdo, me encantaría un contraejemplo concreto: un workflow de equipo donde los agentes sean participantes de primera clase sin reglas explícitas de enrutado y superficies compartidas. Yo todavía no he visto uno.
