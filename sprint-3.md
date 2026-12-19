{% assign img = '/sprint-3/img/' | relative_url %}

[Inicio](index.html) · [Distribuciones](distribuciones/) · [Sprint 1](sprint-1.html) · [Sprint 2](sprint-2.html) · [Sprint 3](sprint-3.html) · [Comparativo](comparativo.html) · [Conclusiones](conclusiones.html) · [Declaración de IA](declaracion-ia.html) · [Sustentación sprint-3](sustemtacion_sprint-3.html) 

# Sprint 3 · Contenedores y Orquestación (Kubernetes)

**Grupo 5** · VM consola `g05-consola` (Fedora Server, `192.168.56.102`) · VM gráfica `g05-grafica` (Zorin OS) · Imagen base del contenedor: **Ubuntu 24.04 LTS**

## Video del sprint 3

<div style="position:relative; padding-bottom:56.25%; height:0; overflow:hidden; max-width:100%;">
  <iframe
    style="position:absolute; top:0; left:0; width:100%; height:100%;"
    src="https://www.youtube.com/embed/S9W0jUBZaj8"
    title="Sprint 3 - Grupo 5"
    frameborder="0"
    loading="lazy"
    referrerpolicy="strict-origin-when-cross-origin"
    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
    allowfullscreen>
  </iframe>
</div>

[Ver video en YouTube](https://www.youtube.com/watch?v=S9W0jUBZaj8)

## 1. Preparación de recursos y código del sprint (`NN05-PJQ8`)

**Qué hicimos:** Asignamos **3 GB de RAM y 2 CPU** a `g05-consola` (Fedora Server) en VirtualBox, verificamos el espacio libre en `/var` y el funcionamiento de Docker sin `sudo` con el usuario `pablo`. Además, guardamos y comprobamos el código del Sprint 3 (`NN05-PJQ8`) en `~/codigo_sprint3.txt` en ambas máquinas virtuales (`g05-consola` y `g05-grafica`).

```bash
ssh pablo@192.168.56.102
nproc && free -h && df -h /var && docker ps && date
echo "NN05-PJQ8" > ~/codigo_sprint3.txt && 
cat ~/codigo_sprint3.txt && date
```

 se ejecuto `ssh` para ingresar a la VM g05-consola  y luego se verifico  el espacio libre y docker con `nproc && free -h && df -h /var && docker ps && date` para luego guardar y comprobar el código del sprint-3 en g05 consola.

![Verificación de recursos, espacio en /var y Docker en g05-consola]({{ img }}Shh_y guardado_del_codigo_sprin3_en_consola.png)

se ejecuto `exit` para proceder a guardar también el código en g05-grafica con el mismo comando de `echo "NN05-PJQ8` y que aparesca como en la anterior imagen con `cat`

![Salida de consola y guardado del código en g05-grafica]({{ img }}exit%20en%20consola%20y%20guardado%20de%20codigo%20sprint%203%20en%20grafica.png)

Realizo una segunda verificacion para asegurarse que quedo guardado usando solamente `cat` para g05-consola

![Código del sprint NN05-PJQ8 en g05-consola]({{ img }}cat_codigo_consola_por_ssh.png)

Realizo una segunda verificacion para asegurarse que quedo guardado usando solamente `cat` para g05-grafica

![Código del sprint NN05-PJQ8 en g05-grafica]({{ img }}cat_codigo_grafica.png)

---

## 2. Construcción de imagen personalizada (`Dockerfile`)

**Qué hicimos:** En `g05-consola` creamos un `Dockerfile` basado en la imagen oficial `ubuntu:24.04` asignada al Grupo 5. Aunque el servidor anfitrión es Fedora Server (`dnf`), dentro del contenedor se utilizó `apt-get` para instalar `git`, `curl`, `nano` y `gcc`, limpiando la caché al finalizar. Creamos el usuario sin privilegios `pablo` (sin forzar UID `1000` porque `ubuntu:24.04` ya lo reserva para `ubuntu`), definimos `USER` y `WORKDIR`, y construimos la imagen `pablo02340/g05-ubuntu:1.0`.

- **Archivo en el repositorio:** [`Dockerfile`](sprint3-g05/Dockerfile)

```bash
ssh pablo@192.168.56.102
mkdir -p ~/sprint3-g05 && cd ~/sprint3-g05
pwd
nano Dockerfile
ls -la
cat Dockerfile

#crear la imagen
docker build -t pablo02340/g05-ubuntu:1.0 .
docker images && date

#Aclaracion: el Dockerfile es el que instala las herramientas u actualiza
```

Se ejecuta `ssh` para volver a g05-consola y luego se usa el `mkdir` para crear la carpeta sprint3-g05 dentro de la carpeta personal (/home/pablo). La opción -p evita errores si la carpeta ya existe. Se usa nano para crear el Dockerfile y luego se verifica permisos con `ls -la` y se revisa el contenido con `cat`.

![Carpeta dedicada y Dockerfile creado]({{ img }}carpeta%20decicada%20y%20Dockerfile%20creado.png)

A continuacion con `docker build` le ordena a Docker leer el Dockerfile `(el cual con RUN apt-get update && apt-get install se instalan git, curl, nano, gcc)`y ensamblar la imagen capa por capa. -t (tag / etiqueta): asigna nombre y versión a la imagen resultante donde `g05-ubuntu` es nombre del repositorio/imagen. y  `1.0` es la etiqueta de versión. Luego ejecuto `docker images && date` que muestra la imagen creada correctamente y la fecha en que fue tomada la evidencia.

![Construcción de la imagen y verificación con docker images]({{ img }}crear%20imagen%20y%20verificacion.png)

**Explicación:** Fijamos una etiqueta LTS (`ubuntu:24.04`) para asegurar reproducibilidad. Usar un usuario no administrador (`pablo`) reduce el riesgo de seguridad frente a ejecutar procesos como `root` dentro del contenedor, y agrupar los comandos en un solo `RUN` limpiando `/var/lib/apt/lists/*` disminuye el tamaño final de la imagen.

---

## 3. Ciclo de vida del contenedor (7 comandos de Docker)

**Qué hicimos:** Probamos los siete comandos fundamentales de gestión de contenedores sobre nuestra imagen personalizada (`run`, `ps`, `exec`, `logs`, `inspect`, `stop` y `rm`), validando el usuario no administrador (`pablo`) y las cuatro herramientas instaladas.

{% raw %}
```bash
docker run -it --name g05-contenedor pablo02340/g05-ubuntu:1.0
# Dentro del contenedor: whoami && id && git --version && curl --version | head -n 1 && gcc --version | head -n 1 && nano --version | head -n 1 && exit

docker ps -a && docker start g05-contenedor && docker ps && date
docker exec -it g05-contenedor bash
# Dentro del contenedor: whoami && cat /etc/os-release | head -n 5 && date && exit

docker logs g05-contenedor && date
docker inspect --format 'Estado={{.State.Status}} ExitCode={{.State.ExitCode}} LogPath={{.LogPath}}' g05-contenedor && date
docker stop g05-contenedor && docker ps -a && date
docker rm g05-contenedor && docker ps -a && date
```
{% endraw %}

Este comando `docker run -it --name` crea un contenedor nuevo a partir de la imagen y ejecuta su proceso principal y se ingresa en Ubuntu y se ejecutaron las pruebas con `whoami && id` y `git ---version y demas herramientas` como se puede verificar en la siguiente imagen para luego usar exit y salir de Ubuntu.

![Prueba de los 7 comandos obligatorios del contenedor]({{ img }}Probar%20los%207%20comandos%20obligatorios%20del%20contenedor.png)

En esta siguiente imagen docker ps -a (--all) lista todos los contenedores, incluidos los detenidos. g05-contenedor con estado Exited (0) (el 0 significa que salió sin errores). `docker start g05-contenedor` vuelve a arrancar el mismo contenedor en segundo plano. Como fue creado con `-it`, su bash queda vivo esperando en segundo plano. docker ps `(sin -a)` muestra únicamente los contenedores que están corriendo ahora mismo. Luego aparece g05-contenedor en estado Up X seconds.

![Comandos del 2 al 4 (ps, start y exec)]({{ img }}PUNTO%203%20del%202%20al%204%20de%20los%207%20comandos.png)

En la máquina g05-consola se ejecutó el comando docker inspect g05-contenedor | head -n 45 && date desde el directorio ~/sprint3-g05 para inspeccionar los metadatos en formato JSON del contenedor /g05-contenedor antes de detenerlo y eliminarlo. En la salida se verificaron sus detalles principales de configuración y ejecución, como el identificador del contenedor, el proceso inicial `(bash)`, el estado activo `(running con ExitCode: 0)`, la plataforma (linux), el controlador de almacenamiento `overlayfs)` y la ruta del archivo de registros `(LogPath)` en `/var/lib/docker/containers/`

![Inspección de metadatos con docker inspect]({{ img }}punto_3_inpeccionar_metadatos.png)

Aquí se muestra la finalización del comando o mejor dicho la salida completa 

![Inspección de metadatos con docker inspect (parte 2)]({{ img }}punto_3_inpeccionar_metadatos2.png)

En la máquina g05-consola se ejecutó el comando `docker inspect --format 'Estado` desde ~/sprint3-g05 para consultar de forma puntual los metadatos clave del contenedor. Además de la parte final de la configuración en JSON `(con modo de red bridge y registros tipo json-file)`, la salida filtrada confirmó que /g05-contenedor se encontraba en estado running, con código de salida 0 y su archivo de logs ubicado en `/var/lib/docker/containers/`.

![Salida de docker inspect]({{ img }}punto_docker_inspec.png)

En la máquina `g05-consola` se ejecutó primero el comando `docker stop g05-contenedor && docker ps -a && date` desde `~/sprint3-g05` para detener el contenedor, confirmando en la lista que pasó al estado Exited (137). A continuación, se ejecutó `docker rm g05-contenedor && docker ps -a && date` para eliminarlo por completo, verificando que g05-contenedor dejó de aparecer en `docker ps -a` y que únicamente permanecieron los contenedores de prueba hello-world previos.

![Detención y eliminación del contenedor]({{ img }}detener_y_eliminar_el_contenedor.png)

**Explicación de cada comando:**
- **`docker run`**: Crea e inicia un nuevo contenedor a partir de la imagen (`-it` abre una terminal interactiva).
- **`docker ps` / `docker ps -a`**: Lista los contenedores en ejecución (`ps`) o todos, incluidos los detenidos (`ps -a`).
- **`docker exec`**: Ejecuta un proceso adicional (como `bash`) dentro de un contenedor que ya está corriendo.
- **`docker logs`**: Muestra la salida estándar y de error generada por el proceso principal del contenedor.
- **`docker inspect`**: Devuelve los metadatos en formato JSON (estado, código de salida, red y ruta de logs en `/var/lib/docker/`).
- **`docker stop`**: Detiene un contenedor en ejecución enviando primero `SIGTERM` y luego `SIGKILL` si no responde.
- **`docker rm`**: Elimina un contenedor detenido del sistema y libera su nombre y capa escribible.

---

## 4. Publicación y validación en Docker Hub

**Qué hicimos:** Iniciamos sesión en Docker Hub usando un *Personal Access Token* (sin exponer credenciales en archivos ni capturas), subimos la imagen pública `pablo02340/g05-ubuntu:1.0`, documentamos su README en la web, eliminamos la copia local con `docker rmi`, comprobamos la descarga desde el registro con `docker pull` y cerramos sesión con `docker logout`.

- **Repositorio público en Docker Hub:** [https://hub.docker.com/r/pablo02340/g05-ubuntu](https://hub.docker.com/r/pablo02340/g05-ubuntu)

```bash
docker login -u pablo02340
docker push pablo02340/g05-ubuntu:1.0 && date

docker rmi pablo02340/g05-ubuntu:1.0
docker images
docker pull pablo02340/g05-ubuntu:1.0
docker images && date
docker logout
```

Ingrece a mi docker y realice la creacion del token donde luego de crearse obtuve el `docker login -u pablo02340` y el `dckr_pat_xVHbTm4Qh` el cual pondré aquí incompleto solo por precaución.  

![Creación del token de acceso]({{ img }}creacion%20del%20token.png)

En g05-consola se verificó la imagen local `(docker images)`, se inició sesión en Docker Hub con `docker login -u pablo02340, confirmando Login Succeeded`y se subió la imagen al repositorio remoto usando `docker push pablo02340/g05-ubuntu:1.0`, completando la carga de todas las capas hasta mostrar su digest: sha256 junto con la fecha de ejecución.

![Inicio de sesión y subida con docker push]({{ img }}docker_docker_push.png)

Se verifico en configuraciones que el repositorio de la etiqueta fuera publico

![Verificación pública del repositorio]({{ img }}verificacion_publica_del_repo.png)

Verificación de la creacion de la etiqueta `1.0` correctamente de `g05 Ubuntu`

![Etiqueta de la imagen en Docker]({{ img }}etiqueta_docker.png)

Revisión basica del repositorio de la etiqueta en docker (en el video ya se muestra con descripción y resumen).

![Evidencia del punto 4, Docker y etiqueta]({{ img }}evidencia_punto_4_docker_y_etiqueta.png)

En g05-consola se eliminó la imagen local usando `docker rmi pablo02340/g05-ubuntu:1.0`, se confirmó su ausencia con docker images (solo quedó hello-world:latest) y luego se volvió a descargar desde Docker Hub con `docker pull pablo02340/g05-ubuntu:1.0`, verificando nuevamente su presencia local y la fecha con `docker images && date`.

![Descarga y eliminación de la imagen de Docker]({{ img }}descargar_y_eliminar_dockerimagen.png)


**Explicación:** Publicar la imagen en un repositorio público permite que cualquier nodo —incluido nuestro clúster de Kubernetes— la descargue sin depender de archivos locales. Borrarla localmente con `rmi` y volverla a bajar con `pull` verifica que el artefacto remoto funciona de forma independiente.

---

## 5. Clúster de Kubernetes con Minikube

**Qué hicimos:** Instalamos Minikube en `g05-consola` y levantamos un clúster local con el driver de Docker (`--driver=docker`) desde el usuario normal `pablo` (sin `sudo`). Verificamos el estado `Ready` del nodo y el uso de disco en `/var`.

```bash
minikube version
minikube start --driver=docker
minikube kubectl -- get nodes && df -h /var && docker system df && date
```
En g05-consola se descargó e instaló Minikube en `/usr/local/bin/minikube (curl -LO ... && sudo install ...)`, eliminando el archivo temporal, y luego se comprobó su correcta instalación con `minikube version`, confirmando la versión `v1.39.0`.

![Instalación de Kubernetes y Minikube]({{ img }}instalacion%20de%20kuber.png)

Se intento realizar la ejecución de `minikube start --driver=docker` por `ssh` pero debido a las limitaciones del pc al tener las dos VMS abiertas el intento de que arrancara minikube resulto en el mensaje «soft lockup» y «apiserver never reported healthy» significa que la máquina de consola se quedó sin CPU o memoria cuando Minikube intentó arrancar (Se tubo que pedir ayuda del profesor para asegurarse que se deberia hacer).

![Arranque del clúster con minikube start (driver 1)]({{ img }}minikube_start_driver1.png)

Aquí se muestra el resto de la salida del comando cuando fallo

![Arranque del clúster con minikube start (driver 2)]({{ img }}minikube_star_driver2.png)

Se ejecutó el comando `minikube kubectl -- get nodes && df -h /var && docker system df && date` para revisar el estado del nodo de Kubernetes y el uso de espacio en disco antes del despliegue, confirmando el nodo minikube (versión v1.37.0) temporalmente en estado NotReady, un consumo del 33 % en /var (8,1G disponibles de 12G), el resumen de recursos ocupados por Docker (2.351GB en imágenes y 952.1MB en volúmenes) y la fecha de ejecución.

![Variables de Minikube]({{ img }}minikube_var.png)

Se volvió a ejecutar el comando anterior pero en la terminal de powershell, algo curioso en g05-consola, una vez que el clúster pasó de NotReady a Ready (control-plane), el uso en /var subió ligeramente de 4,0G (33 %) a 4,1G (34 %) porque Minikube generó los datos internos, registros y capas del sistema de Kubernetes al completar su arranque, lo cual también incrementó el tamaño del volumen local (de 952.1MB a 1.05GB) y del contenedor activo (de 2.789MB a 3.518MB), mientras las imágenes (2.351GB) y la caché de compilación (463.4MB) permanecieron iguales.

![Estado del nodo Minikube y variables]({{ img }}minikube_get_nodes_y_var.png)

establecí la conexión SSH a g05-consola `(ssh pablo@192.168.56.102)`, se eliminó cualquier rastro del clúster previo (debido al error anteriormente visto) con minikube delete y se volvió a iniciar con `minikube start --driver=docker`. En la salida se observó el arranque con Minikube v1.39.0 sobre Fedora 45 usando 2 CPUs y 2956 MB de RAM, la advertencia por la memoria asignada al nodo, un primer fallo temporal en kubeadm init que Minikube reintenta automáticamente y la generación de los certificados internos para Kubernetes `v1.37.0`.

![Conexión SSH desde PowerShell y minikube start]({{ img }}ssh_powershell_minikube_star.png)

Finaliza la salida del comando siendo esta ves un éxito al no mostrar el error y permitir seguir ejecutando los próximos comandos

![Conexión SSH desde PowerShell y minikube start (parte 2)]({{ img }}ssh_powershell_minikube_star2.png)

**Explicación:** En Minikube un único nodo virtual actúa simultáneamente como plano de control (`control-plane`) y nodo trabajador. Cuando `get nodes` reporta `Ready`, el clúster está listo para recibir manifiestos y programar Pods.

---

## 6. Deployment, Pods y validación interna

**Qué hicimos:** Creamos el manifiesto `g05-deployment.yaml` apuntando a nuestra imagen pública `pablo02340/g05-ubuntu:1.0` con **2 réplicas** y el comando `["sleep", "infinity"]` para mantener los contenedores activos. Luego aplicamos el manifiesto e ingresamos a uno de los Pods con `exec` para confirmar el usuario no administrador (`pablo`) y las herramientas instaladas.

- **Manifiesto en el repositorio:** [`g05-deployment.yaml`](sprint3-g05/g05-deployment.yaml)

```bash
nano ~/sprint3-g05/g05-deployment.yaml
cat ~/sprint3-g05/g05-deployment.yaml
minikube kubectl -- apply -f ~/sprint3-g05/g05-deployment.yaml
minikube kubectl -- get pods -o wide && date
minikube kubectl -- exec -it NOMBRE_DEL_POD -- bash
# Dentro del pod: whoami && id && git --version && gcc --version | head -n 1 && date && exit
```

 Creo con nano el `g05-deployment.yaml` en `~/sprint3-g05` para despues `minikube kubectl -- apply -f ~/sprint3-g05/g05-deployment.yaml` seguido de `get pods -o wide y date`, creando el despliegue `deployment.apps/g05-app` con dos pods (g05-app-6b7969d6fc-vr7wc y g05-app-6b7969d6fc-x7lwp) que inicialmente aparecieron en estado `Pending (0/1)`. Al repetir la comprobación segundos después, ambos pods ya habían pasado a estado `Running (1/1)` dentro del nodo minikube, con sus respectivas IPs internas 10.244.0.4 y 10.244.0.3.

![Creación del YAML con nano, minikube y kubectl]({{ img }}nano_crea_yaml_minikube_kubectl.png)

En g05-consola se ingresó de forma interactiva al pod mediante `minikube kubectl -- exec -it g05-app-6b7969d6fc-vr7wc -- bash` y se ejecutó `whoami && id && git --version && gcc --version | head -n 1 && date` para validar el entorno interno. La salida confirmó que el contenedor corre con el usuario no administrador pablo (uid=1001, gid=1001), cuenta con git (2.43.0) y gcc (13.3.0 sobre Ubuntu 24.04), y mostró la fecha en UTC (Fri Dec 18 03:18:26 UTC 2026), para luego cerrar la sesión con exit y regresar al nodo anfitrión.

![Ingreso al Pod y datos del Pod]({{ img }}ingresar_pod_ver_datos_de_pod.png)


**Explicación:** Un **Pod** es la unidad mínima ejecutable en Kubernetes, mientras que un **Deployment** declara el estado deseado (imagen, comando y número de réplicas). Se agregó `sleep infinity` porque la imagen base no ejecuta un demonio persistente y, sin un proceso continuo, los Pods terminarían entrando en `CrashLoopBackOff`.

---

## 7. Escalado a 4 réplicas y autorrecuperación (Self-Healing)

**Qué hicimos:** Escalamos el Deployment `g05-app` de 2 a **4 réplicas**, eliminamos manualmente uno de los Pods activos y verificamos que Kubernetes recreó uno nuevo automáticamente hasta mantener las 4 réplicas en estado `Running`.

```bash
minikube kubectl -- scale deployment g05-app --replicas=4
minikube kubectl -- get pods && date

minikube kubectl -- delete $(minikube kubectl -- get pods -o name | head -1)
minikube kubectl -- get pods && date
```

se escaló el despliegue a cuatro réplicas mediante `minikube kubectl -- scale deployment g05-app --replicas=4` y se comprobó su estado con `get pods y date`, confirmando la creación de dos pods nuevos `(g05-app-6b7969d6fc-dc484 y g05-app-6b7969d6fc-h29rr, con 84s de antigüedad)` que se sumaron a los dos existentes (vr7wc y x7lwp, con 18m), quedando los cuatro en estado Running `(1/1)` sin reinicios.

![Escalado del Deployment a 4 pods]({{ img }}escalado_a_4_pods.png)

En g05-consola se ejecutó `minikube kubectl -- delete $(minikube kubectl -- get pods -o name | head -1)` seguido de get pods y date para comprobar la autorreparación del despliegue: al eliminarse g05-app-6b7969d6fc-dc484, el ReplicaSet lo reemplazó automáticamente por g05-app-6b7969d6fc-lpgzc. Se repitió el comando una segunda vez para verificar el comportamiento, eliminándose `g05-app-6b7969d6fc-h29rr` y creándose `g05-app-6b7969d6fc-fkvdd`, y finalmente se confirmó con `minikube kubectl -- get pods && date que los cuatro pods (fkvdd, lpgzc, vr7wc y x7lwp)` permanecían activos en estado `Running (1/1)`.

![Eliminación de un Pod y verificación de su recreación]({{ img }}eliminar_y_verificar_un_pod.png)

**Explicación:** El controlador **ReplicaSet** gestionado por el Deployment `g05-app` supervisa continuamente cuántos Pods coinciden con la etiqueta `app: g05-app`. Al borrar uno y quedar solo 3 frente a las 4 réplicas declaradas, el ReplicaSet crea inmediatamente un Pod nuevo (con otro sufijo aleatorio y menor `AGE`) para restaurar el estado deseado.

---

## 8. Errores y soluciones

| Error | Causa | Solución |
|---|---|---|
| Conflicto al crear usuario con UID `1000` en `ubuntu:24.04` | La imagen oficial `ubuntu:24.04` ya trae un usuario `ubuntu` con UID `1000`. | Crear el usuario con `useradd -m -s /bin/bash pablo` sin el parámetro `-u 1000`. |
| Aviso de memoria al iniciar `minikube start` con 3 GB | Con 3072 MB de RAM Minikube advierte que queda poco margen para el sistema anfitrión. | Verificar que la salida finalice en `Done!` y el nodo pase a `Ready`; mantener `g05-grafica` apagada durante las pruebas si el host tiene 8 GB de RAM. |
| Error `Liquid syntax error` al compilar en GitHub Pages | Jekyll interpretó las llaves dobles `{{.State.Status}}` del comando `docker inspect` como una etiqueta Liquid. | Rodear el bloque de código con `{% raw %}` y `{% endraw %}` para que GitHub Pages lo muestre tal cual. |
| Demora (~30 s) al eliminar un Pod con `kubectl delete` | El proceso `sleep infinity` (PID 1) ignora la señal `SIGTERM` inicial hasta que expira el tiempo de gracia. | Esperar el cierre forzado de Kubernetes y confirmar el nuevo Pod con `minikube kubectl -- get pods`. |
|Error con minikuber|El usar ssh desde la vm grafica debido a que los componentes del pc no soportan ambas VMS encendidas para el punto 5|cerrar la vm grafica y ejecutar comandos desde ssh del pc fisico con powershell|
