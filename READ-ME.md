# Proyecto 1 · Mi web en AWS - Librería Tinta

## 1. Arquitectura
libreria-vpc -> libreria-publica -- libreria-rt-publica -- libreria-igw
                                  
## 2. Red (B1)
| Recurso | Nombre | Configuracion |
| --- | --- | --- |
| VPC | libreria-vpc | CIDR 10.0.0.0/16 |
| Subred publica | libreria-publica | CIDR 10.0.1.0/24, us-east-1a, IP publica automatica activada |
| Internet Gateway | libreria-igw | Asociado a libreria-vpc |
| Tabla de rutas | libreria-rt-publica | Ruta 0.0.0.0/0 -> libreria-igw, asociada a libreria-publica |

| La SUBRED es PUBLICA debido a que su tabla de rutas incluye la ruta 0.
| 0.0.0/0 hacia el Internet Gateway, lo que permite que el trafico 
| entre y salga de internet. La IP pública automática hace que la 
| instancia sea alcanzable desde fuera, pero sin esa ruta no serviría 
| de nada. 

## 3. Seguridad (B2)
Grupo de seguridad `libreria-web-sg` en `libreria-vpc`:

| Tipo | Puerto | Origen |
| --- | --- | --- |
| HTTP | 80 | 0.0.0.0/0 |
| SSH | 22 | Mi IP |

| La SSH solo se pone en mi IP, debido a que este da a una terminal en
| el servidor, lo que me permite modificar cualquier cosa yo, como un
| administrador. HTTP se abre a todo el mundo para que puedan acceder a 
| la web pero no a la terminal de administrador.

## 4. Servidor web (B3)
| NOMBRE: libreria-web |
| AMI: Amazon Linux 2023 |
| TIPO: t3.micro |
| PAR DE CLAVES: vockey |
| RED: libreria-vpc | SUBRED: libreria-publica | GRUPO SEGURIDAD: libreria-web-sg |
| ETIQUETAS: Proyecto = P1, Alumno = Alvaro Atienza |

| Se usa el script de datos de usuario [scripts/user-data1.sh].
| Se ejecura una sola vez en el arranque, instalando nginx, activandolo
| y sustituyendo la pagina de inicio por la de la libreria, con 
| la informacion de esta. {Horario, Direccion y Recomendacion}

| COMPROBACION: Abrir 'http://54.84.105.157/' para ver la pagina web.

| PROBLEMAS ENCONTRADOS:
| 1. Pagina no iniciaba {ERR: Se acabo el tiempo de Espera}
|   [SOLUCION]
|   Probar con una ventana de incognito y con Datos Mobiles, no la Wifi
|   del Instituto ya que intuyo de que el FireWall me bloqueaba el
|   acceso al puerto 80.

## 5. Presupuesto (B4)
| ESTIMACION 
| [Instancia 't3.micro' {Linux, On Demand}, encendida 24/7 (US-EAST-1)]:
|
| ENLACE: https://calculator.aws/#/estimate?id=dbe07cfc60a449bac14b82378ade4f8a3613903a
| COSTE MENSUAL: 7.59 USD
|
| Como abaratar el coste: como la web es sencilla y estable, se podria
| contratar la instancia con un Savings Plan o una instancia reservada 
| a 1 año, que reduce el precio por hora respecto a On-Demand. Tambien
| se puede detener la instancia fuera del horario en que se necesite.
## 6. Uso de IA
| HERRAMIENTA: Claude (Anthropic).
|
| PROMPTS UTILES: 
| 1. "Ayúdame a hacer todo lo que pide este enunciado, pero guiándome paso a paso, sin darme la solución directa."
| 2. "¿Esto está bien?" (pegando mi script de user-data para que lo revisara).
| 3. "Me da ERR_CONNECTION_TIMED_OUT al abrir la IP pública, ¿qué reviso?".
|
| ERRORES DETECTADOS:
| Ningun error de parte de la IA, ayudo y hizo su función perfectamente