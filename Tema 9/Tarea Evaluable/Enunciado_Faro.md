# Operación Faro · ¿Está aislada la wifi de invitados?

**2.º DAM · Ciberseguridad · Tema 9 | Individual | 75 minutos | 10 puntos**

Mañana se celebra una jornada de puertas abiertas. Un visitante afirma que su portátil ha recibido respuesta de un equipo de Administración. Dirección necesita decidir si puede abrir la wifi al público. Tu informe debe permitir que otro técnico reproduzca tus conclusiones.

## Expediente del centro

| Zona | Red | Equipos de interés |
|---|---|---|
| Personal | 10.9.10.0/24 | Estación del profesorado 10.9.10.5 |
| Administración | 10.9.20.0/24 | Servidor de expedientes 10.9.20.8 e impresora 10.9.20.9 |
| Invitados | 10.9.30.0/24 | Portátiles con terminaciones .21, .22 y .23 |

El inventario confirma estas asignaciones durante toda la prueba. El punto de acceso admite WPA3. Todos los equipos del personal son compatibles. Algunos visitantes solo admiten WPA2 con AES.

| SSID | Configuración actual |
|---|---|
| Faro-Personal | WPA2-Personal con AES, clave compartida sin renovar tras la baja de un empleado |
| Faro-Visitas | WEP, WPS activo y comunicación entre clientes habilitada |

**Política aprobada.** Invitados solo puede iniciar conexiones hacia Internet. Debe quedar aislado de ambas redes internas y del resto de visitantes. Personal puede comprobar el servidor de expedientes mediante ping. Se admiten las respuestas a comunicaciones autorizadas.

**Evidencia.** Faro.pcap contiene tráfico simulado de una prueba de conectividad en el punto de tránsito entre redes. Se ven solicitudes antes de aplicar las reglas y las respuestas que vuelven. El fichero no contiene tramas de radio ni registros de decisiones del cortafuegos.

## 1. Evalúa el punto de acceso · 15 min · 2 puntos

Identifica cuatro problemas o riesgos concretos del inventario inalámbrico. Para cada uno escribe el dato observado, una consecuencia y una medida correctora. Propón una configuración para cada SSID que respete la compatibilidad descrita. Indica qué cambio aplicarías primero y por qué.

## 2. Reconstruye la prueba en Kali · 25 min · 3,5 puntos

1. Extrae el ZIP y abre Faro.pcap en Wireshark mediante Archivo → Abrir. Trabaja sobre el archivo sin iniciar una captura en directo. Deja Metasploitable apagada.
2. Anota el número total de tramas. Construye filtros de visualización para separar las solicitudes de eco ICMP de sus respuestas. Anota expresiones y recuentos.
3. Agrupa las solicitudes por pareja de origen y destino. Completa una fila por pareja. Cuenta cada respuesta en la fila de la solicitud original.
4. Filtra las respuestas procedentes de Administración dirigidas a Invitados. Identifica los visitantes que las reciben. Documenta una solicitud y su respuesta mediante números de trama, direcciones y número de secuencia.
5. Adjunta dos capturas propias legibles. En la primera deben verse el filtro de solicitudes y el contador. En la segunda, el filtro de respuestas de Administración a Invitados y las direcciones. Incluye tu identificador de aula en una ventana de terminal visible junto a Wireshark.

| Origen inicial | Destino | Solicitudes | Respuestas | ¿Lo permite la política? | ¿Qué demuestra el tráfico? |
|---|---|---:|---:|---|---|
| … | … | … | … | … | … |

## 3. Corrige el perímetro · 20 min · 3 puntos

Diseña en papel una política para un cortafuegos que evalúa de arriba abajo y aplica la primera coincidencia. Supón que los servicios de red básicos ya están resueltos y que Internet corresponde a la interfaz WAN.

- Escribe una tabla ordenada con origen, destino, protocolo o estado, acción y registro. Incluye respuestas, excepciones permitidas, restricciones y acción predeterminada. Indica dónde aplicarías el aislamiento entre visitantes.
- Diseña tres pruebas posteriores al cambio. Incluye una comunicación prohibida, otra permitida y una comprobación entre visitantes. Para cada una indica origen, destino, resultado esperado y evidencia que consultarías para confirmar la causa. No ejecutes las pruebas.
- Explica qué dato adicional pedirías para determinar por qué un equipo de la captura no responde.

## 4. Informa a Dirección · 15 min · 1,5 puntos

Redacta entre 80 y 120 palabras. Decide si abrirías la wifi ahora, cita un dato cuantificado, explica qué sigue sin demostrarse y fija dos condiciones verificables para autorizar la apertura. Bajo el informe, en una frase aparte, clasifica por nivel de información una futura auditoría en la que recibirías el esquema parcial y una cuenta de visitante, sin acceso a la configuración interna. Justifica tu elección.

## Entrega

Entrega un único PDF llamado **Apellido_Nombre_Faro.pdf** con los cuatro apartados, las tablas y las dos capturas. Reserva los últimos cinco minutos del bloque final para comprobar que se leen los filtros y que tus recuentos cuadran.
