# AI_LOG · Team Challenge SQL (Murder Mystery y Shoppy)

Este registro no cuenta para la nota. Sirve para ver dónde vais solos y dónde os apoyáis. Si no habéis usado IA en una parte, dejad el nivel en 0: también es un dato útil.

**Grupo:** (nombres)

**Herramientas usadas:** (ChatGPT, Claude, Gemini, Copilot, el asistente de BigQuery... o ninguna)

> El repositorio es público: no pongáis datos personales, IDs de proyecto ni contraseñas en los prompts que copiéis aquí.

## Resumen por parte

Niveles: **0** sin IA · **1** consulta puntual, el trabajo es nuestro · **2** la IA escribe partes y las adaptamos · **3** casi todo lo escribe la IA

| Parte | Quién la ha llevado | Nivel de IA (0-3) | Nº de prompts | ¿Lo podríais repetir sin IA? (sí / en parte / no) |
|---|---|---|---|---|
| I · Murder Mystery | | | | |
| II · Diseño del modelo | Robert | 1 | 2 | SI |
| II · Esquema SQL | | | | |
| II · Datos sintéticos y tests | | | | |
| III · BigQuery | | | | |

## Registro de prompts

Copiad este bloque por cada prompt que haya influido en vuestro trabajo.

### Parte X · Prompt 1

- **Objetivo:** qué queríais resolver.
- **Prompt:** copiadlo tal cual.
- **Respuesta relevante:** la parte que usasteis, resumida.
- **Cambios:** qué modificasteis y por qué.
- **Comprobación:** cómo verificasteis que funcionaba (un test de calidad, un cálculo a mano, el coste en BigQuery…).
- **Decisión propia:** qué decidisteis vosotros.

Robert 
Le di un prompt inical con el trabajo, en el cual le especifique mi parte y mis tareas, el cual fue el siguiente:
"Te voy a dar un trabajo, quiero que me asistas, no me des toda la solución, a no ser que en algunas partes te lo pida yo explicítamente. Estas últimas semanas he estado un poco ausente de las clases porque me esta costando empezar el trabajo. Yo soy DEV I y mi parte son aquella que pone (parte II). Este caso, necesito que me orientes en algunas partes y te haré mas consultas."

Parte Diseño de modelo - Prompt 1
**Objetivo:** 
Entender bien el ejercicio
**Prompt:**
Explicame paso a paso las siguientes preguntas. Hasta aqí he llegado yo, con mi criterio y ahroa necesito, tu opinión. como te he dicho anteriormente no me des directamente la solucion, corrigeme errores y guiame. Preguntas:
1. En el ejericio, suministros es las 4 clave, y tendria como clave primaria la pieza y el provedor? sería la unión entre las dos tablas, correcto?
2. Necesito entender la cardinalidad en ete ejercicio, que significan cada denominación (1:N, N:M…)

**Respuesta**
1. ¡Buena pregunta! Ahí es donde entra la lógica del modelo y donde muchos dudan al principio. Vamos a pensarlo juntos con una prueba sencilla
Sí, suministros es la tabla que conecta proveedores y piezas, guardando además los datos propios de cada suministro: cantidad y fecha

2. En tu diagrama actual hay 3 líneas de relación (y por tanto 3 cardinalidades que marcar), aunque conceptualmente representen una relación N:M resuelta con tabla intermedia.
Relación 1 (CATEGORIAS — PIEZAS): 1:N (una categoría agrupa muchas piezas; cada pieza pertenece a una sola categoría).  
Relación 2 (PROVEEDORES — SUMINISTROS/ENVIOS): 1:N (un proveedor puede hacer muchos suministros/envíos; cada suministro corresponde a un proveedor).   
Relación 3 (PIEZAS — SUMINISTROS/ENVIOS): 1:N (una pieza puede aparecer en muchos suministros/envíos en distintas fechas o de distintos proveedores; cada suministro registra una pieza).  

**Cambios:** 
confirmar que las partes estan correctas y continuar

**Comprobación**
Ver que realmente tenía sentido la respuesta

**Decisión propia**
Continuar le trabajo basandonos en esa información

Parte Diseño de modelo - Prompt 2
**Objetivo:** 
enlazar el cuadro del modelo al readme
**Prompt:**
como enlazo un archivo al readme?
**Respeusta**
"Pasos para dejarlo enlazado y subido en tu rama
Abre README.md en la sección donde encaje el modelo (por ejemplo, en documentación o diseño de la base de datos) y pega la línea anterior.

Comprueba en la vista previa de Markdown de VS Code (Ctrl+Shift+V o Cmd+Shift+V) que la imagen carga y se ve bien.

Verifica que sigues en tu rama de trabajo (no en main) y haz add, commit y push del README.md junto con docs/modelo_shoppy.png"

**Cambios** 
Colocar la respuesta al archvio readme

