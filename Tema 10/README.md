# Cine Órbita · ¿Quién puede ver la recaudación?

**2.º DAM · Ciberseguridad · Tema 10 · Entrenamiento por parejas · 145 minutos tras la explicación**

A las 20:30 se abre la venta para el estreno. Una espectadora dice que desde el vestíbulo ha podido consultar cuántas entradas se han vendido. Dirección quiere saber si es cierto. Tenéis que mantener la cartelera disponible y proteger la caja. Todos los datos son ficticios.

Una persona opera y otra anota predicciones y comprueba resultados. Intercambiad puestos después del ejercicio 3. Cada uno responderá individualmente al cierre. Trabajad únicamente con los servicios de este proyecto.

## 1. Dibujad las fronteras · 15 min

Sin abrir aún compose.yaml, dibujad tres zonas. El visitante está en el exterior simulado. El empleado y la caja deben estar en la LAN. El portal recibe al público y consulta la cartelera en la DMZ. El público solo debe consultar la raíz del portal. El empleado necesita la caja y carece de acceso directo a la cartelera.

Dibujad cada comunicación necesaria con una flecha, origen, destino y puerto. Todo el tráfico de la maqueta es HTTP sobre TCP 80. Marcad dónde registraríais las solicitudes web. Completad la columna «Debe» antes de arrancar.

| Origen | Destino | Debe permitir o denegar | Antes | Después | Prueba o mensaje |
|---|---|---|---|---|---|
| visitante | portal/ | | | | |
| visitante | portal/caja | | | | |
| visitante | cartelera/ | | | | |
| visitante | caja/ | | | | |
| empleado | caja/ | | | | |
| empleado | cartelera/ | | | | |

## 2. Abrid el cine · 15 min

Extraed el ZIP completo. Iniciad Docker Desktop con contenedores Linux. Abrid la carpeta que contiene compose.yaml en VS Code y una terminal PowerShell en esa carpeta.

~~~powershell
docker compose config --quiet
docker compose up -d
docker compose ps
docker compose exec visitante wget -S -O - http://portal/
~~~

Comprobad que hay cinco servicios en ejecución y que se lee el título de la película. Abrid también http://127.0.0.1:18080/ en Windows. ¿Por qué aparece 18080 en el navegador y 80 dentro del proyecto? Si 18080 está ocupado, cambiad solo ese número por 18081 en compose.yaml y repetid el arranque.

## 3. Investigad el aviso · 25 min

Ejecutad las seis pruebas desde los dos puestos virtuales. Guardad la salida en vuestra carpeta.

~~~powershell
.\pruebas.ps1 | Tee-Object -FilePath antes.txt
docker compose logs --tail 15 portal
~~~

Si Windows bloquea el script, abridlo en VS Code, seleccionad todo y ejecutad el texto en la terminal PowerShell. También podéis repetir este patrón para cada fila cambiando el origen y la ruta.

~~~powershell
docker compose exec visitante wget -S -T 3 -O - http://portal/caja
~~~

Anotad el código HTTP y el contenido o el error exacto. Un 403 acredita que un servidor respondió. Un error de nombre indica que la petición ni siquiera llegó a HTTP. Si un contenedor está parado, la prueba queda pendiente.

Buscad dos peticiones en el registro del portal y relacionadlas con la tabla. ¿Puede el portal ignorar una consulta que sí ha sucedido? Identificad la fila que confirma o desmiente el aviso y conservad una captura propia.

## 4. Reparad sin cerrar la taquilla · 30 min

Abrid compose.yaml y portal.conf. Rodead las redes de cada servicio en vuestro dibujo. Localizad una pertenencia a una red que sobra. Proponed el cambio mínimo y justificadlo antes de editar. Conservad activos los cinco servicios y todas las funciones legítimas.

~~~powershell
Copy-Item compose.yaml original.txt
# Editad compose.yaml y guardadlo antes de seguir
docker compose config --quiet
docker compose up -d
.\pruebas.ps1 | Tee-Object -FilePath despues.txt
~~~

Completad «Después». Mostrad una prueba de que el visitante ya no obtiene la recaudación y otra de que el empleado sigue consultándola. Verificad la portada. ¿Qué prueba habría faltado si solo hubierais comprobado la denegación?

## 5. Llega una petición urgente · 20 min

Marketing necesita una ruta pública /horarios que muestre la misma cartelera. Antes de tocar nada, probadla desde visitante. En portal.conf duplicad el bloque exacto de la raíz dentro de server. Cambiad el selector de la copia a «location = /horarios» y conservad la barra final del destino de proxy_pass.

~~~powershell
docker compose exec portal nginx -t
docker compose exec portal nginx -s reload
docker compose exec visitante wget -S -O - http://portal/horarios
docker compose exec visitante wget -S -O - http://portal/horarios/privado
docker compose logs --tail 10 portal
~~~

Recargad solo si la validación es correcta. Explicad por qué las dos rutas merecen respuestas distintas. Entregad las dos líneas del registro que lo demuestran. Repetid las seis pruebas originales.

## 6. Dos identidades y una baja · 20 min

La empresa abre otra sala. Una taquillera se conecta a la wifi corporativa y una supervisora trabaja desde casa. Disponéis de punto de acceso empresarial, servidor RADIUS, directorio de usuarios, VPN y segundo factor.

1. Dibujad el recorrido de cada conexión. Elegid qué componente verifica la identidad, qué recurso se permite y qué evento se registra.
2. La supervisora solo consulta informes. ¿Debe poder administrar la caja? Redactad una regla y un ejemplo de registro ficticio con hora, usuario, recurso y resultado.
3. A las 21:15 termina su contrato. Proponed dos acciones inmediatas y una comprobación que incluya la sesión que ya estaba abierta.

## 7. Ensayo individual · 15 min

Sin consultar a la pareja, resolved este cambio. La cartelera pasa a la nube y la caja sigue en el cine. El proveedor propone publicar ambos servicios para simplificar el mantenimiento.

En media página dibuja la alternativa, escribe dos permisos y una denegación con origen y destino, y aporta una prueba positiva y otra negativa con sus resultados esperados. Explica qué parte de la práctica te permite defender tu decisión.

## Cierre · 5 min

Conservad el esquema, la tabla, los dos ficheros de resultados, la captura y la configuración final. Añadid un parte de tres frases con el hallazgo, la corrección y la evidencia. Cada integrante guarda su ensayo. Es material de entrenamiento.

~~~powershell
docker compose down
~~~

## Si Docker no está disponible

Usad compose.yaml y portal.conf como plano. Dos servicios pueden comunicarse por nombre en esta maqueta si comparten una red. El portal puede hacer una segunda solicitud a la cartelera. Aplicad las reglas de ruta del fichero. Una persona simula cada solicitud con el dedo sobre el plano y la otra responde como servidor. Intercambiad planos con otra pareja para verificar la corrección. Marcad los resultados como predicciones y dejad la comprobación real para un equipo operativo.

