[Inicio](index.html) · [Distribuciones](distribuciones/) · [Sprint 1](sprint-1.html) · [Sprint 2](sprint-2.html) · [Sprint 3](sprint-3.html) · [Comparativo](comparativo.html) · [Conclusiones](conclusiones.html) · [Declaración de IA](declaracion-ia.html) · [Sustentación sprint-3](sustemtacion_sprint-3.html) 

# Sprint 2 · Servicios

**Grupo 5** · VM consola `g05-consola` (Fedora Server) · VM gráfica `g05-grafica` (Zorin OS)

## Video del sprint

<iframe width="560" height="315" src="https://www.youtube.com/embed/wOMkNsdrwEk" title="Sprint 2" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>

- **Scripts del Sprint 2:** [Ver carpeta de scripts en el repositorio](https://github.com/pablobueno-bit/Proyecto-final---sistemas-operativos-g05/tree/main/sprint-2/scripts)

## 1. Usuarios y grupo

**Qué hicimos:** Un usuario por integrante y un usuario invitado, el grupo `proyecto` y la carpeta `/srv/proyecto`: el grupo lee y escribe, los demás no entran.

```bash
sudo groupadd proyecto
sudo useradd -m kevin && sudo passwd kevin
sudo useradd -m invitado && sudo passwd invitado
sudo usermod -aG proyecto pablo && sudo usermod -aG proyecto kevin
sudo mkdir -p /srv/proyecto
sudo chown root:proyecto /srv/proyecto
sudo chmod 770 /srv/proyecto
id pablo && id kevin && id invitado
getent group proyecto
ls -ld /srv/proyecto
date
```

Para empezar decidimos ejecutar todos los comandos de forma consecutiva para la creacion de los 2 nuevos usuarios (kevin y invitado) y la creación del grupo proyecto 

![Usuarios y grupo en consola](sprint-2/img/sprint-2/img/fedora/Consola-Usuarios%20y%20grupo.png)

**Explicación:** Se realizo la ejecución de todos los comando requeridos para la configuración de usuarios, creación del grupo proyecto y permisos /srv/proyecto en Fedora Server. Donde la imagen evidencia la creación del grupo proyecto, los usuarios Kevin y invitado para luego asignar los usuarios pablo y kevin al grupo con usermod -aG y la configuración de /srv/proyecto con la propiedad root:proyecto y se restringieron sus permisos a `770` (drwxrwx---), otorgando control total al dueño y al grupo, y bloqueando cualquier acceso a otros usuarios. validando con el comando id pablo && id kevin && id invitado siendo asi que este comando certifica que invitado no pertenece al grupo proyecto y con getent group proyecto arroja los usuarios que si pertenecen al grupo `proyecto` (GID `1001`) y pos ultimo se concatena el comando ls -ld /srv/proyecto el cual ` muestra los permisos `drwxrwx---` y la propiedad `root proyecto` con el comando daten para evidenciar la fecha de la captura.

## 2. sudo y permisos

**Qué hicimos:** Asignamos privilegios administrativos al usuario `pablo` mediante el grupo `wheel` en Fedora Server, comprobamos que el usuario `invitado` tiene denegado el uso de `sudo` y aplicamos cambios de permisos numéricos (`chmod 640`), simbólicos (`chmod g+w,o-r`) y de propietario/grupo (`chown pablo:proyecto`) sobre `~/prueba_permisos.txt`.

```bash
sudo usermod -aG wheel pablo
sudo -l -U pablo && sudo -l -U invitado
sudo -u invitado sudo -n true
touch ~/prueba_permisos.txt
chmod 640 ~/prueba_permisos.txt && ls -l ~/prueba_permisos.txt
chmod g+w,o-r ~/prueba_permisos.txt && ls -l ~/prueba_permisos.txt && date
sudo chown pablo:proyecto ~/prueba_permisos.txt
ls -l ~/prueba_permisos.txt
date
```

En esta primera imagen se realizo la ejecución de los dos primeros comandos para la asignación y comprobación de privilegios. Se aprecia la comprobación del usuario `pablo` con sudo permitido y el usuario `invitado` con sudo negado

![sudo permitido y sudo negado](sprint-2/img/sprint-2/img/fedora/Sudo%20permitido%20y%20Sudo%20negado.png)

Ahora podemos apreciar la ejecución del resto de comandos para la creación del archivo con touch ~/prueba_permisos.txt y asiganr permisos con chmod (no requiere sudo al ser el dueño del archivo y pertenecer al grupo `wheel`) y sudo chowm (si requiere sudo por seguridad de linux ya que solo root puede transferir la propiedad de un archivo a otro usuario)

![Ejemplo chown y chmod](sprint-2/img/sprint-2/img/fedora/Ejemplo%20chown%20y%20chmod.png)

**Explicación:**
- **Grupo `wheel` y `sudo`:** En Fedora, el grupo `wheel` otorga permisos de administrador. `sudo -l -U pablo` confirma privilegios `(ALL) ALL`, mientras que `invitado` queda bloqueado (`is not allowed to run sudo`), aplicando el principio de mínimo privilegio.
- **Permisos (`chmod`):** `640` deja el archivo en `-rw-r-----` (lectura y escritura para el dueño, solo lectura para el grupo y sin acceso para otros). Con `g+w,o-r` se añade escritura al grupo y se mantiene restringido para otros (`-rw-rw----`).
- **Propietario y grupo (`chown`):** `sudo chown pablo:proyecto` asigna el archivo al usuario `pablo` y al grupo colaborativo `proyecto`, verificado en el `ls -l` final.

## 3. Firewall

**Qué hicimos:** Activamos `firewalld` con el servicio SSH permitido en `g05-consola`, levantamos un servidor HTTP temporal en el puerto `8080`, comprobamos que `curl` desde `g05-grafica` falla por el bloqueo del firewall y finalmente habilitamos el puerto `8080/tcp` para verificar la respuesta exitosa.

```bash
# En g05-consola: activar firewalld y permitir SSH
sudo systemctl enable --now firewalld
sudo firewall-cmd --permanent --add-service=ssh
sudo firewall-cmd --reload
sudo firewall-cmd --state
sudo firewall-cmd --list-all
date

# En g05-consola: obtener IP, levantar servidor en el puerto 8080 y verificar escucha
ip -br a
python3 -m http.server 8080 &
ss -tuln | grep 8080

# En g05-grafica: conexión fallida (puerto bloqueado)
curl -I --connect-timeout 5 http://192.168.56.102:8080


# En g05-consola: abrir el puerto 8080/tcp de forma permanente
sudo firewall-cmd --permanent --add-port=8080/tcp
sudo firewall-cmd --reload
sudo firewall-cmd --list-all
date

# En g05-grafica: conexión exitosa tras abrir el puerto
curl -I --connect-timeout 5 http://192.168.56.102:8080
pkill -f http.server
date
```

En la imagen a continuación se realiza la ejecución de los comandos para activar el `firewalld` y el estado inicial de puertos.  Al revisar el estado con `--state` y `--list-all`, se confirma que el firewall está en ejecución (`running`), que el servicio `ssh` está permitido y que la línea `ports:` aparece vacía demostrando que el puerto `8080/tcp` está cerrado antes de iniciar las pruebas, junto con la fecha y hora mediante `date`.

![Activación firewall, verificación SSH y puerto 8080 cerrado](sprint-2/img/sprint-2/img/fedora/activacion%20firewall,%20verificacion%20ssh%20y%20puerto%208080%20cerrado.png)

En la imagen vemos la ip de la VM g05-consola para realizar desde la VM g05-grafica el ssh para realizar el intento de acceder al puerto del servidor wed temporal que levantamos con `python3 -m http.server 8080 &` y `ss -tuln | grep 8080`

![IP y levantamiento de servidor temporal en VM consola](sprint-2/img/sprint-2/img/fedora/ip%20y%20levantamiento%20de%20servidor%20temporal%20en%20VM%20consola.png)

Ahora verificamos que efectivamente el intento de acceder con `curl -I --connect-timeout 5 http://192.168.56.102:8080` falla debido a que aun no abrimos el puerto 8080 

![curl que falla desde VM gráfica](sprint-2/img/sprint-2/img/zorin/Curl%20para%20ingresar%20al%20puerto%20en%20VM%20grafica.png)

Procedemos a abrir el puerto 8080 usando `sudo firewall-cmd --permanent --add-port=8080/tcp` para luego usar `sudo firewall-cmd --reload` para recargar las reglas y comprobamos que el puerto 8080 ya aparece en `ports` al ejecutar `sudo firewall-cmd --list-all && date` como se ve en la evidencia a continuacion.

![Apertura del puerto 8080 y recarga de reglas](sprint-2/img/sprint-2/img/fedora/se%20abre%20puerto%208080%20y%20se%20recargan%20las%20reglas.png)

Se realizo nuevamente el comando `curl -I --connect-timeout 5 http://192.168.56.102:8080` y se concateno con `date` dando como resultado una conexión exitosa como se muestra en la iamgen

![curl exitoso al habilitar puerto 8080](sprint-2/img/sprint-2/img/zorin/curl%20exitoso%20al%20habilitar%20puerto%208080.png)

Ahora para finalizar el punto de firewall procedí a detener el servidor usando `pkill -f http.server`

![Detención del servidor temporal](sprint-2/img/sprint-2/img/fedora/al%20detener%20el%20servidor.png)

**Explicación:** Un puerto (como el `8080`) es el punto lógico por el que un servicio escucha conexiones de red. Al inicio `curl` fallaba porque `firewalld` en Fedora Server bloquea por defecto las conexiones entrantes a puertos no autorizados; al agregar `8080/tcp` con `--permanent` y recargar las reglas (`--reload`), el tráfico desde `g05-grafica` quedó permitido y el servidor respondió.

## 4. Llave SSH y actualización

**Qué hicimos:** generamos el par de llaves en la gráfica, copiamos la pública a la consola y entramos sin contraseña; actualizamos el sistema.

```bash
ssh-keygen -t ed25519 -N "" -f ~/.ssh/id_ed25519 -C "pablo-g05"
ssh-copy-id -i ~/.ssh/id_ed25519.pub pablo@192.168.56.102
ssh -o PasswordAuthentication=no pablo@192.168.56.102
sudo dnf upgrade -y
date
```

Se generan las llaves SSH sin frase de paso con el comando `ssh-keygen -t ed25519 -N "" -f ~/.ssh/id_ed25519 -C "pablo-g05"` como se puede apreciar en la imagen y se copia la llave publica a g05-consola con `ssh-copy-id -i ~/.ssh/id_ed25519.pub USUARIO_CONSOLA@IP-DE-CONSOLA` que pide la contraseña una única vez. Al final se ingresa sin contraseña a g05-consola con el comando `ssh -o PasswordAuthentication=no pablo@192.168.56.102` de forma exitosa

![Creación y copia de llaves SSH](sprint-2/img/sprint-2/img/zorin/creacion%20y%20copiando%20llaves%20ssh.png)

Se `ejecuo hostname && whoami && date` para verificar que si estuviera correcta la conexión por el comando `ssh` ejecutado anteriormente  

![Verificación hostname y whoami](sprint-2/img/sprint-2/img/zorin/hostname%20y%20whoami.png)

Se realizo la actualización del sistema con `sudo dnf upgrade -y` (-y es la respuesta automática "si" para actualizar los paquetes ya que sin esto, el sistema preguntaría `¿Está de acuerdo [s/N]:` lo cual no afecta el resultado, solo es para ahorrarse esa pausa, también aclaro, creo que me confundí al ejecutar el comando directamente en consola pero seria el mismo resultado en la VM g05-grafica por ssh a la g05-consola).

![Actualización del sistema en VM consola](sprint-2/img/sprint-2/img/fedora/actualizacion%20sistema%20en%20VM%20consola.png)

**Explicación:** La diferencia entre llave pública y llave privada:** La **llave pública** (`id_ed25519.pub`) actúa como un candado que puede compartirse sin riesgo y se instala en el servidor remoto (`g05-consola`), mientras que la **llave privada** (`id_ed25519`) es la única credencial capaz de abrirlo y permanece estrictamente guardada y secreta en el equipo cliente (`g05-grafica`), cabe aclarar que a pesar que ambas comparte el mismo nombre base `id_ed25519`pero por dentro tienen contenido, tamaño, permisos y funciones completamente distintos. Al conectarse, el servidor valida criptográficamente que el cliente posee la llave privada correspondiente, permitiendo el acceso sin enviar contraseñas por la red.

## 5. Script gráfico

**Qué hicimos:** creamos con nano el archivo `organizar_archivos.sh` que clasifica los archivos de una carpeta por tipo. Se le asignaron los permisos necesarios y se verifico que funcionara correctamente. Al igual que se crea el Lanzador `.desktop` y se verifico su funcionamiento correctamente

```bash
nano ~/organizar_archivos.sh
chmod +x ~/organizar_archivos.sh
bash -n ~/organizar_archivos.sh
~/organizar_archivos.sh
```

Se crea el archivo `.sh` del script con `nano ~/organizar_archivos.sh` y se le otorgan permisos con `chmod` y `bash` revisa que no haya errrores de escritura y por ultimo se verifica que que el script funcione con `~/organizar_archivos.sh`

![Creación y permisos del script en VM gráfica](sprint-2/img/sprint-2/img/zorin/creacion%20y%20permisos%20para%20el%20scrip%20VM%20grafica.png)

```bash
# Para la creación del archivo del .desktop 
mkdir -p ~/.local/share/applications
nano ~/.local/share/applications/miscript.desktop
chmod +x ~/.local/share/applications/miscript.desktop
ls ~

# Se copia el lanzador al escritorio:
cp ~/.local/share/applications/miscript.desktop ~/Escritorio/
# Permisos de ejecución para la copia del escritorio
chmod +x ~/Escritorio/miscript.desktop

#Comando para borrar la carpeta de prueba, antes de la toma de evidencia:
rm -rf ~/pruebas_script 
```
Se crea el archivo del `.desktop` con `nano` y se le da permisos `chmod +x` luego se uso `ls ~` para ver el nombre de la carpeta del escritorio luego se copio al escritorio el lanzador con `cp ~`  y se le da permisos `chmod +x` para por ultimo borrar la carpeta de prueba con `rm -rf ~/pruebas_script ` como se puede apreciar a continuacion.

![Creación del archivo .desktop](sprint-2/img/sprint-2/img/zorin/creacionde.desktop.png)

Se muestra el icono del ejecutable en el escritorio despues de la ejecución de los anteriores comandos

![Ícono en el escritorio](sprint-2/img/sprint-2/img/zorin/.descktop_en_el_escritorio.png)

Se abre 2 veces el ejecutable .desktop (Organizador grupo 05) donde la primera ventana muestra que se ejecuto el script y organizo correctamente los archivos según el tipo de archivo y en la segunda ventana del ejecutable el script se ejecuta nuevamente pero ya no hay archivos que organizar ya que esto lo hizo la primera ejecución. 

![Ejecución desde el ícono .desktop](sprint-2/img/sprint-2/img/zorin/abrir_el_.desktop_2_veces.png)

**Explicación:** El condicional `if` detecta que la carpeta ya existe y que no quedan archivos sueltos en la raíz por organizar, por lo que no duplica ni sobreescribe nada y reporta `Archivos organizados: 0`, mostrando intacto el contenido de las subcarpetas.  . Se borra la carpeta de prueba con `rm -rf ~/pruebas_script ` para lograr ejecutar nuevamente el lanzador y este organice desde 0  los archivos según el tipo como se apreciar en esta ultima imagen.

## 6. Script de consola

**Qué hace:** En Fedora Server (`g05-consola`) por medio de la conexion `ssh` se desarrolló el script en Bash `backup_proyecto.sh` para automatizar el respaldo del directorio `/srv/proyecto`. Se le otorgaron permisos de ejecución (`chmod +x`), se validó su sintaxis con `bash -n` y se realizaron pruebas de ejecución exitosa y fallo controlado, confirmando mediante `echo $?` que retorna código `0` cuando el respaldo finaliza correctamente y un valor distinto de cero ante un error.

```bash
ssh pablo@192.168.56.102
nano ~/backup_proyecto.sh
chmod +x ~/backup_proyecto.sh
bash -n ~/backup_proyecto.sh
```
Para realizar los siguientes puntos se realizo la conexión por `ssh` para facilitar el proceso y se realizo una actualización de nano (por si acaso), se concedieron los permisos con `chmod` y verificación de errores con `bash` como en el script de g05-grafica   

![Permisos y verificación de sintaxis del script de consola](sprint-2/img/sprint-2/img/zorin/chmod%20y%20bash%20luego%20del%20scrip%20de%20consola.png)

```bash
~/backup_proyecto.sh /carpeta/inexistente ; echo "Codigo de salida: $?"
~/backup_proyecto.sh /tmp ; echo "Codigo de salida: $?"
date
```
A continuación se realizo la demostración de los 2 casos de `~/backup_proyecto.sh`, donde uno resulta en fallo y el siguiente resulta Exitoso y realiza el respaldo correctamente y por ultimo se muestra con `date` el momento de la toma de evidencia.

![Caso que funciona y caso que falla](sprint-2/img/sprint-2/img/zorin/Cazo%20de%20fallo%20y%20caso%20de%20exito%20evidencia%20punto%206.png)

**Explicación:** el manejo de los códigos de salida ($?) del script backup_proyecto.sh: devuelve el código `2` cuando la carpeta de destino pasada como argumento no existe (/carpeta/inexistente), indicando a la terminal que el proceso falló y deteniendo la ejecución (además del código `1` previsto en la validación inicial si se omite el argumento), mientras que devuelve el código `0` al recibir una ruta válida (/tmp), confirmando que el respaldo comprimido .tar.gz de /srv/proyecto se creó correctamente y sin errores..

## 7. Procesos

```bash
# Instalación de psmisc y htop, Procesos y lectura de /proc
sudo dnf install -y psmisc htop
ps aux | head -n 10
pstree | head -n 10
pgrep -l sshd
top -b -n 1 | head -n 15
cat /proc/loadavg
head -n 3 /proc/meminfo
head -n 6 /proc/self/status
date

```
se instalan `psmisc` (un paquete de herramientas para administrar procesos) y `htop` (un visor de procesos en tiempo real para la consola, con interfaz a color y navegación con teclado)

![Instalación de psmisc y htop](sprint-2/img/sprint-2/img/zorin/instalacion%20de%20psmisc%20htop.png)

Comencé a ejecutar los comandos para ver los procesos activos, el arbol de procesos, busqueda por nombre y la informacion directa del kernel en `/proc`. 

![Procesos y lectura de /proc 1](sprint-2/img/sprint-2/img/zorin/procesos%20y%20lectura%20de%20proc%201.png)

En esta siguiente imagen se termina de ejecutar todos los comandos de la sección de comandos `Instalación de psmisc y htop, Procesos y lectura de /proc`

![Procesos y lectura de /proc 2](sprint-2/img/sprint-2/img/zorin/procesos%20y%20lectura%20de%20proc%202.png)

**Explicación**: Los comandos `ps aux` y `top -b -n 1` muestran la lista de procesos, uso de CPU/RAM y estado general. `pstree` muestra la jerarquía padre–hijo de los procesos. El pgrep -l sshd: búsqueda del PID de un servicio específico (SSH). `cat /proc/loadavg, head -n 3 /proc/meminfo y head -n 6 /proc/self/status`: archivos virtuales del kernel que muestran carga del sistema, memoria y estado del proceso actual.

```bash
# Prioridades, señales y estados r-s-t
ps -eo pid,stat,comm | awk 'NR==1 || $2 ~ /^R/'
sleep 300 &
P=$!
ps -o pid,stat,ni,comm -p $P
renice -n 5 -p $P
ps -o pid,stat,ni,comm -p $P
kill -STOP $P
ps -o pid,stat,comm -p $P
kill -CONT $P
kill $P
nice -n 10 sleep 200 &
ps -eo pid,stat,ni,comm | grep "[s]leep 200"
pkill -f "sleep 200"
date
```

En esta imagen se puede verificar la ejecución  `ps -eo pid,stat,comm | awk 'NR==1 || $2 ~ /^R/'` para ver un proceso en estado `R`, se ejecuta `sleep 300 &` para lanzar un proceso en segundo plano (nace en estado S - Sleeping) y guardar su PID. Luego se cambiar su prioridad (NI pasa de 0 a 5) con renice y para detenerlo con senal STOP con el comando `kill -STOP $P` (pasa a estado T - Stopped) y reanudarlo con CONT. Por ultimo ejecute el resto de comandos para lanzar un proceso directamente con prioridad 10 (nice) y cerrarlo por nombre (pkill).

![Prioridades, señales y estados](sprint-2/img/sprint-2/img/zorin/prioridades_señales_y_estados_r-s-t.png)

```bash
# proceso zombi.py
nano ~/zombi.py
python3 ~/zombi.py &
sleep 1
ps -eo pid,ppid,stat,comm | awk 'NR==1 || $3 ~ /^Z/'
date
```
Se demuestra la creación e identificación de un proceso en estado zombi (Z) en g05-consola mediante la creación del script zombi.py con `nano` ejecutadose en segundo plano. Al ejecutarse, el proceso padre (PID 11508) crea un proceso hijo (PID 11510) que finaliza de inmediato, pero como el padre permanece dormido sin leer su código de salida, el hijo queda retenido en la tabla de procesos. Al filtrar los procesos activos con ps y awk, se comprueba que el PID 11510 (asociado al PPID 11508) aparece en estado Z y marcado como python3 <defunct>, confirmando que ya no consume ejecución pero espera ser recogido. finalmente, tras registrar la fecha con date, el proceso padre termina (Hecho) y el sistema libera automáticamente al proceso zombi.

![Creación del proceso zombi](sprint-2/img/sprint-2/img/zorin/Creacion%20del%20zombi.png)

**Explicación:** A continuación explicaremos que es cada estado (R, S, T y Z):
* **R (Running / En ejecución):** El proceso está usando la CPU en ese instante o está en la cola listo para ejecutarse.
* **S (Sleeping / Durmiendo):** El proceso está pausado de forma interrumpible esperando un evento (como un temporizador `sleep`, entrada de teclado o datos de red) y despierta al recibir una señal o completarse ese evento.
* **T (Stopped / Detenido):** El proceso fue congelado por una señal de control (como `kill -STOP` o `Ctrl + Z`) y no avanza hasta recibir la señal de reanudación (`kill -CONT`).
* **Z (Zombie / Defunct):** El proceso ya terminó y liberó su memoria, pero su entrada sigue en la tabla de procesos esperando a que su proceso padre recoja su código de salida..

## 8. Docker Engine

```bash
cat /etc/os-release | head -n 4
uname -m
df -h /var
ping -c 2 download.docker.com

sudo dnf config-manager addrepo --from-repofile https://download.docker.com/linux/fedora/docker-ce.repo
sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

Se realiza la ejecucion de `cat, uname -m` solamente para verificar versión de Fedora y la arquitectura del procesador para verificar compatibilidad con los paquetes de docker, con el comando `df -h /var` el espacio total, usado y disponible de la partición donde se monta `/var`. Luego ejecutando `ping -c 2 download.docker.com` Envía solo 2 paquetes de prueba (-c 2) al servidor de Docker para comprobar conectividad a internet y resolución DNS antes de instalar. ya con `sudo dnf config-manager addrepo --from-repofile` ejecutandose, este descarga y agrega el repositorio oficial de Docker CE a dnf, permitiendo que Fedora encuentre e instale la versión oficial de Docker. Ya ultimo `sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin` se descarga todo lo necesario para compilar imagenes y gestionas aplicaciones multicontenedor.

![Verificación de /var y repositorio oficial de Docker](sprint-2/img/sprint-2/img/zorin/verificacion_de_var-y_agregar_repo_oficial_de_docker.png)

En esta imagen solo es para confirmar que se realizo la instalación de todo lo anterior de forma correcta y si errores. algo curioso es  que al final se instalaron 7 paquetes en total.

![Finalización de instalación de los 5 paquetes](sprint-2/img/sprint-2/img/zorin/finalizacion%20de%20instalacion%20de%20los%205%20paquetes.png)

```bash

sudo systemctl enable --now docker
sudo systemctl status docker --no-pager | head -n 6

sudo usermod -aG docker pablo && sudo usermod -aG docker kevin
```

A continuación se presenta la  ejecución de `sudo systemctl enable --now docker` para que Docker arranque al mismo tiempo que al encender el sistema y lo inicie de inmediato mientras que  `sudo systemctl status docker --no-pager | head -n 6` consulta el estado del servicio Docker sin pausar la pantalla y muestra las primeras 6 lineas que confirman que queda habilitado y en ejecución `(active (running))`.

![Inicio del servicio Docker y adición al grupo docker](sprint-2/img/sprint-2/img/zorin/inicio%20del%20servicio%20docker%20y%20agregar%20al%20grupo%20docker.png)

```bash
exit
ssh pablo@192.168.56.102

docker version
docker ps 
docker run hello-world
docker info | grep "Docker Root Dir"
df -h /var/lib/docker
date
```

Después de agregar los usuarios al grupo docker (pablo y kevin) se cierra sesion de forma exitosa el ssh de la maquina de consola para que se recarguen las reglas con el comando `exit` y volviendo a ingresar con `ssh` para ejecutar el `docker version` para verificar la información del Docker instalado en g05-consola.

![Cierre de sesión y ejecución de docker version](sprint-2/img/sprint-2/img/zorin/cerrar%20sesion%20y%20volver%20a%20entrar%20y%20ejecutar%20docker%20version.png)

Ahora ejecutamos `docker ps` el cual muestra la tabla vacía de contenedores en ejecución sin pedir contraseña ni dar error de permisos. luego con `docker run hello-world` se descarga la imagen de prueba e imprime Hello from Docker!

![docker ps y docker run hello-world](sprint-2/img/sprint-2/img/zorin/docker%20ps%20y%20run%20hello%20world.png)

Se realiza la ejecución de `docker info | grep "Docker Root Dir"` confirma la ruta /var/lib/docker y df -h muestra su uso de disco. Por ultimo se confirma la fecha de la evidencia con `date`.

![docker info y últimos comandos](sprint-2/img/sprint-2/img/zorin/docker%20info%20y%20ultimos%20comandos.png)

**Explicación:** Al ejecutar docker run hello-world sin sudo, el usuario pablo se comunica directamente con el Docker daemon, un servicio que corre con privilegios de root. Pertenecer al grupo docker permite darle órdenes sin contraseña a ese servicio —como montar la raíz del equipo (/) dentro de un contenedor—, por lo que en términos de seguridad equivale a tener permisos de administrador total.

Como confirman `docker info` y `df -h`, Docker guarda sus datos en `/var/lib/docker`, dentro de la partición dedicada /var (`/dev/sda2`, con 552 MB usados de 12 GB). En Linux, /var está destinado a archivos de tamaño variable y en crecimiento constante; alojar allí las imágenes y contenedores evita que su expansión llene la partición raíz (`/`) y llegue a bloquear el sistema operativo.

DATO CURIOSO: La imagen hello-world es diminuta. Esta imagen de prueba está hecha específicamente para pesar apenas unos 10 a 20 KB (menos de 0,02 MB), ya que solo contiene un pequeño binario que imprime texto en pantalla.

## Código del sprint

```bash
ssh pablo@192.168.56.102
echo "NN05-MD42" > ~/codigo_sprint2.txt
cat ~/codigo_sprint2.txt && date
```
Se guardo en cada VM el código del grupo para el sprint 2

![codigo_sprint2.txt con cat y date](sprint-2/img/sprint-2/img/zorin/se_guardo_codigo-grupo_enVM.png)

## Errores y soluciones

| Error | Causa | Solución |
|---|---|---|
| La VM de consola se reiniciaba sola | Desconocida | Reiniciar el equipo |
| ssh en primeros intentos no responde | Un numero mal digitado | Se digito correctamente el IP de la VM de consola |
| cargado de imagenes en Githud | los espacios | Quitarlos y reemplazarlos por `_` |
