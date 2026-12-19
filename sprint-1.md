[Inicio](index.html) · [Distribuciones](distribuciones/) · [Sprint 1](sprint-1.html) · [Sprint 2](sprint-2.html) · [Sprint 3](sprint-3.html) · [Comparativo](comparativo.html) · [Conclusiones](conclusiones.html) · [Declaración de IA](declaracion-ia.html) · [Sustentación sprint-3](sustemtacion_sprint-3.html) 

# Sprint 1 · Montaje

**Grupo 5** · VMs: `g05-grafica` (Zorin OS) y `g05-consola` (Fedora Server)

## Video del sprint

<iframe width="560" height="315" src="https://www.youtube.com/embed/2NYRG-uS-0s" title="Sprint 1" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe>

[Ver video en YouTube](https://youtu.be/2NYRG-uS-0s)

## 1. VM gráfica (g05-grafica)

Estos son los detalles la VM grafica llamada g05-grafica y a continuación se mostrara la evidencia de todo lo que se realizo con ella

![Maquina_grafica_detalles](<sprint-1/sprint-1/img/zorin/Grafica_detalles.png>)

**Qué hicimos:** [instalamos Zorin OS con particionado manual en un disco de 25 GB, con 2 CPU y 4 GB de RAM, 128 MB memoria de video].

| Partición | Tamaño | Por qué ese tamaño |
|---|---|---|
| `/` | [14 GB] | Aloja el sistema operativo, librerías y aplicaciones instaladas con margen para actualizaciones. |
| swap | [2 GB] | Respalda la memoria física en disco para evitar cierres por falta de RAM sin quitar demasiado espacio. |
| `/home` | [9 GB] | Guarda los archivos y configuraciones del usuario aprovechando todo el espacio libre restante del disco. |

**Comandos:**

```
lsblk
df -h
cat /etc/fstab
```
En esta imagen mostramos el particionado manual de la maquina grafica (aclaramos que se ve así porque lastimosamente perdimos la imagen que había antes del recuadro emergente) 

![Particionado manual](<sprint-1/sprint-1/img/zorin/particionado manual.jpeg>)

En esta imagen mostramos el particionado por medio del comando lsblk

![lsblk](<sprint-1/sprint-1/img/zorin/maquina grafica.jpeg>)

En esta imagen muestra cuánto espacio libre/usado tiene cada partición montada en formato legible (GB/MB) con el comando df -h y  luego se puede apreciar el comando cat /etc/fstab el cual muestra cómo quedan configuradas las particiones para montarse automáticamente al iniciar el sistema.

![df y fstab](<sprint-1/sprint-1/img/zorin/2 terminal.jpeg>)



**Instalación de los navegadores y editores de texto:**

**Comandos:**

```
sudo apt update
sudo apt install -y chromium-browser firefox
sudo apt install -y geany vim nano
sudo dnf install -y make rsync curl git wget
which make rsync curl git wget

```
En la siguiente imagen se puede apreciar el uso del sudo apt update el cual descarga y actualiza la lista local de paquetes disponibles desde los repositorios configurados en el sistema.

![Navegadores2](<sprint-1/sprint-1/img/zorin/4a018a04-daa4-495e-b787-2a878e326c7f.jpg>)

En esta se realizo la instalación de los navegadores con el comando sudo apt install -y chromium-browser firefox

![Navegadores1](<sprint-1/sprint-1/img/zorin/Captura de pantalla 2026-11-26 101358.png>)

Aquí se ven a los 2 navegadores instalados ya abiertos y funcionando 

![Navegadores2](<sprint-1/sprint-1/img/zorin/navegadores.jpeg>)

en la siguiente se instalaron los editores de texto/codigo con sudo apt install -y geany vim nano

![Navegadores2](<sprint-1/sprint-1/img/zorin/Captura de pantalla 2026-11-26 102415.png>)

Finalizacion de la instalacion de los Verificación de las rutas de los navegadores y editores ejecutando: which brave-browser firefox geany vim nano 

![Navegadores3](<sprint-1/sprint-1/img/zorin/Captura de pantalla 2026-11-26 105035.png>)

Ahora se pueden apreciar los 3 editores de texto abiertos

![Editores de textos](<sprint-1/sprint-1/img/zorin/editores de textos.jpeg>)


**Aqui damos por finalizado el proceso de instalar los mavegadores y los editores de texto/codigo para la maquina g05-grafica**.

## 2. VM consola (g05-consola)

Estos son los detalles la VM de consola llamada g05-consola y a continuación se mostrara la evidencia de todo lo que se realizo con ella

![Maquina_consola_detalles](<sprint-1/sprint-1/img/zorin/Consola_detalles.png>)

**Qué hicimos:** [instalamos Fedora Server con particionado manual, 25 GB, 2 CPU, 2 GB de RAM, 16 MB memoria de video].

| Partición | Tamaño | Por qué ese tamaño |
|---|---|---|
| `/` | [7 GB] | Supera el mínimo de 5 GB para alojar el sistema operativo base, servicios, configuraciones y herramientas solicitadas con margen libre. |
| swap | [2 GB] | Duplica el mínimo de 1 GB exigido para dar espacio de intercambio y respaldo de memoria ante picos de carga. |
| `/var` | [12 GB] | Supera el mínimo de 10 GB porque aquí Docker y Minikube guardan imágenes, contenedores y volúmenes en /var/lib/docker sin llenar el resto del sistema. |
| `/home` | [3.9 GB] | Supera el mínimo de 1 GB para almacenar archivos de usuario, scripts, códigos y carpetas de trabajo de forma aislada. |
 | `BIOS boot` | [2 MB] | Es una partición pequeña de arranque necesaria cuando el disco usa tabla GPT en modo BIOS/legado para alojar el cargador de arranque. |

**Comandos:**

```
lsblk
df -h
cat /etc/fstab
which make rsync curl git wget
date
Aclaración: se concatenaron los anteriores comandos en una sola linea como se indica mas adelante

comando de instalación de herramientas de consola:
sudo dnf install -y make rsync curl git wget

comando usado al final: --version
```
Empezamos con el editor manual de particiones del installardor de fedora server, aquí decidnos el tamaño de cada partición como se indico en la tabla anterior

![Partición importante](<sprint-1/sprint-1/img/fedora/consola_partcion_importante.jpeg>)

Se inicia la  instalación de las herramientas de la VM de consola con el comando: sudo dnf install -y make rsync curl git wget

![Inicio de instalación de herramientas](<sprint-1/sprint-1/img/fedora/Consola_inicio_instalacion_herramientas.jpeg>)

Finalización de la instalación de herramientas y después se ejecuta los comandos concatenados para revisar las particiones y verificar la ruta  : date && lsblk && df -h && cat /etc/fstab && which make rsync curl git wget

![Finalización de instalación de herramientas](<sprint-1/sprint-1/img/fedora/Consola_finalizacion_DeInstalizacion_herramientas.jpeg>)

Se realizo la ejecución del comando --version en las 2 siguientes imágenes concatenado con el comando date
 
![comando --version](<sprint-1/sprint-1/img/fedora/comando_version_1.png>)

![comando --version2](<sprint-1/sprint-1/img/fedora/comando_version_2.png>)

**Explicación:** En estas dos ultimas imágenes se realizo la ejecución del comando --versión para revisar la versión de cada herramienta que se instalo en la maquina de consola. El comando arrojo correctamente la información de versión de cada una sin errores. 
## 3. Red

**Qué hicimos:** [adaptador 1 en NAT y adaptador 2 en solo anfitrión en las dos VMs].

En estas imágenes se puede validar que están en NAT y solo anfitrión ambas VM

Adaptador de  Red de la VM grafica

![verifica red grafica](sprint-1/sprint-1/img/zorin/grafica_verifacion_red.jpeg)

Adaptador de  Red de la VM consola

![verifica red consola](<sprint-1/sprint-1/img/fedora/Consola_adaptador_red.jpeg>)

**Comandos:**

```
ip a
ping -c 2 IP_DE_LA_OTRA_VM
date

Aclaración: se uso la concatenacion: date && ip a

```
A continuación se puede visualizar el uso del comando  "date && ip a" el cual arrojo como resultado para la VM grafica: 192.168.56.101. y para la VM  de consola: 192.168.56.102.

En la VM grafica:

![IP de la VM gráfica](<sprint-1/sprint-1/img/zorin/grafica_ip_a.jpeg>)

En la VM de consola

![IP de la consola](<sprint-1/sprint-1/img/fedora/consola_ip_a.jpeg>)

**Explicación:** En VirtualBox, cada máquina virtual configurada únicamente en NAT queda aislada detrás de su propio espacio de traducción de direcciones de red (NAT) virtual y por eso no se podrían ver mutuamente solo con NAT.

Ahora se muestra la ejecucion del comando "ping -c 2 IP_DE_LA_OTRA_VM" en ambas MVS

En la VM grafica:

![Prueba de ping en VM gráfica](<sprint-1/sprint-1/img/zorin/grafica_ping.jpeg>)

En la VM de consola

![Prueba de ping](<sprint-1/sprint-1/img/fedora/consola_ping.jpeg>)

**Explicación:** El comando ping -c 2 IP_DE_LA_OTRA_VM sirve para comprobar si la otra máquina virtual (g05-grafica o g05-consola) responde en la red enviando exactamente 2 paquetes de prueba y deteniéndose automáticamente.

## 4. SSH

**Qué hicimos:** Con el comando de ssh conectamos la VM grafica con la VM de consola como se podrá apreciar a continuación.

```
hostname && whoami && date
ssh usuario@IP_DE_LA_CONSOLA
sudo poweroff
date
echo "NN05-3GSN" > ~/codigo_sprint1.txt && cat ~/codigo_sprint1.txt && date
cat ~/codigo_sprint1.txt && date

```
Ejecutamos el comando ssh pablo@192.168.56.102

![Conexión SSH en VM gráfica](<sprint-1/sprint-1/img/zorin/grafica_ssh.jpeg>)

**Explicación:** es el comando que permite abrir una terminal remota en otra máquina a través de la red mediante una conexión cifrada (SSH significa Secure Shell).
ssh: El programa cliente que inicia la conexión segura hacia el servidor remoto.

usuario: El nombre de la cuenta con el que iniciare sesión en la máquina de destino (pablo)

@: Separador que indica «en» (conectar tal usuario en tal dirección).

IP_DE_LA_CONSOLA: La dirección IP de la máquina a la que te conectas (en tu proyecto, la IP del adaptador solo-anfitrión de g05-consola, que es 192.168.56.102).



Se ejecuto el comando hostname && whoami && date al ya haber conectado y iniciado sesión en la terminal de la VM de consola a traves de la terminal de la VM grafica 

![Hostname de la VM gráfica](<sprint-1/sprint-1/img/zorin/grafica_hostname.jpeg>)

**Explicación:** hostname: Imprime el nombre del equipo donde se está ejecutando el comando y demuestra que no esta en la terminal locar de g05-grafica.

whoami: Muestra el usuario activo en esa sesión (pablo)

date: Imprime la fecha y hora del sistema


Ahora se crea el archivo para el código que nos fue asignado con el comando: echo "NN05-3GSN" > ~/codigo_sprint1.txt && cat ~/codigo_sprint1.txt && date y luego cat ~/codigo_sprint1.txt && date

![Código del Sprint 1 en VM gráfica](<sprint-1/sprint-1/img/zorin/grafica_codigo_sprint1.jpeg>)

Antes del final ejecutamos el comando sudo poweroff para cerrcar la conexion entre ambas maquinas y volver a la terminar de la propia VM grafica

![Apagado con sudo poweroff en VM gráfica](<sprint-1/sprint-1/img/zorin/grafica_sudo_poweOff.jpeg>)

Finalmente ejecutamos sudo poweroff en la VM grafica para apagarla y cerrarla, a continuación se muestra el después de ejecutar el comando  

![Verificación después de sudo poweroff](<sprint-1/sprint-1/img/zorin/grafica_sudo_powerOff_despues.jpeg>)


## 5. Instantáneas

**Qué hicimos:** una instantánea llamada `instalación-limpia` por VM, con la VM apagada siguiendo los pasos dados en la guia proporcionada por el profesor.

Instantánea de la VM grafica 

![Instalación limpia en VM gráfica](<sprint-1/sprint-1/img/zorin/grafica_instalacion_limpia.jpeg>)

Instantánea de la VM de consola

![Instalación limpia](<sprint-1/sprint-1/img/fedora/Consola_instalación_limpia.jpeg>)

**Explicación:** Una instantánea (snapshot) en VirtualBox guarda el estado exacto de una máquina virtual en un momento determinado —incluyendo su disco duro y su configuración— para que se pueda volver a ese punto más adelante.
En la práctica funciona como un punto de guardado de un videojuego.

## Código del sprint

En este apartado veremos nuevamente la creación del archivo.txt del código que nos asigno el profe solo que esta ves como se ve en cada una de las VMS

En la VM grafica: cabe aclarar que esta captura se tomo antes de cerrar con sudo poweroff la VM grafica

![Archivo de código en VM gráfica](<sprint-1/sprint-1/img/zorin/grafica_archivo_codigo.jpeg>)

En la VM de consola: se ingresaron nuevamente los comandos concatenados para ver que sucedía (ya que en cuando se conecto con la VM grafica se creo desde haya ) : echo "NN05-3GSN" > ~/codigo_sprint1.txt && cat ~/codigo_sprint1.txt && date


![Archivo de código en VM consola](<sprint-1/sprint-1/img/fedora/creacion_txt_codigo_consola.png>)


## Errores y soluciones

| Error | Causa | Solución |
|---|---|---|
| Problemas al poner símbolos | distribución de teclados por el idioma | cambiar la distribución a teclado de US |
| Pequeño error al crear particiones en fedora server | No haber creado la partición BIOS boot | Se creo la partición |
