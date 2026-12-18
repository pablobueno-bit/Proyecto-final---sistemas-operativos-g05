{% assign img = '/sprint-3/img/' | relative_url %}

[Inicio](index.html) · [Distribuciones](distribuciones/) · [Sprint 1](sprint-1.html) · [Sprint 2](sprint-2.html) · [Sprint 3](sprint-3.html) · [Comparativo](comparativo.html) · [Conclusiones](conclusiones.html) · [Declaración de IA](declaracion-ia.html)

# Sprint 3 · Contenedores y Orquestación (Kubernetes)

**Grupo 5** · VM consola `g05-consola` (Fedora Server, `192.168.56.102`) · VM gráfica `g05-grafica` (Zorin OS) · Imagen base del contenedor: **Ubuntu 24.04 LTS**

## Video del sprint

<iframe width="560" height="315" src="https://www.youtube.com/embed/ID_DEL_VIDEO"
 title="Sprint 3 - Grupo 5" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe>

[Ver video en YouTube](https://youtu.be/ID_DEL_VIDEO)

---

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

![Prueba de los 7 comandos obligatorios del contenedor]({{ img }}Probar%20los%207%20comandos%20obligatorios%20del%20contenedor.png)
![Comandos del 2 al 4 (ps, start y exec)]({{ img }}PUNTO%203%20del%202%20al%204%20de%20los%207%20comandos.png)
![Inspección de metadatos con docker inspect]({{ img }}punto_3_inpeccionar_metadatos.png)
![Inspección de metadatos con docker inspect (parte 2)]({{ img }}punto_3_inpeccionar_metadatos2.png)
![Salida de docker inspect]({{ img }}punto_docker_inspec.png)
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

![Creación del token de acceso]({{ img }}creacion%20del%20token.png)
![Inicio de sesión y subida con docker push]({{ img }}docker_docker_push.png)
![Verificación pública del repositorio]({{ img }}verificacion_publica_del_repo.png)
![Etiqueta de la imagen en Docker]({{ img }}etiqueta_docker.png)
![Evidencia del punto 4, Docker y etiqueta]({{ img }}evidencia_punto_4_docker_y_etiqueta.png)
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

![Instalación de Kubernetes y Minikube]({{ img }}instalacion%20de%20kuber.png)
![Arranque del clúster con minikube start (driver 1)]({{ img }}minikube_start_driver1.png)
![Arranque del clúster con minikube start (driver 2)]({{ img }}minikube_star_driver2.png)
![Variables de Minikube]({{ img }}minikube_var.png)
![Estado del nodo Minikube y variables]({{ img }}minikube_get_nodes_y_var.png)
![Conexión SSH desde PowerShell y minikube start]({{ img }}ssh_powershell_minikube_star.png)
![Conexión SSH desde PowerShell y minikube start (parte 2)]({{ img }}ssh_powershell_minikube_star2.png)

**Explicación:** En Minikube un único nodo virtual actúa simultáneamente como plano de control (`control-plane`) y nodo trabajador. Cuando `get nodes` reporta `Ready`, el clúster está listo para recibir manifiestos y programar Pods.

---

## 6. Deployment, Pods y validación interna

**Qué hicimos:** Creamos el manifiesto `g05-deployment.yaml` apuntando a nuestra imagen pública `pablo02340/g05-ubuntu:1.0` con **2 réplicas** y el comando `["sleep", "infinity"]` para mantener los contenedores activos. Luego aplicamos el manifiesto e ingresamos a uno de los Pods con `exec` para confirmar el usuario no administrador (`pablo`) y las herramientas instaladas.

- **Manifiesto en el repositorio:** [`g05-deployment.yaml`](sprint3-g05/g05-deployment.yaml)

```bash
cat ~/sprint3-g05/g05-deployment.yaml
minikube kubectl -- apply -f ~/sprint3-g05/g05-deployment.yaml
minikube kubectl -- get pods -o wide && date
minikube kubectl -- exec -it NOMBRE_DEL_POD -- bash
# Dentro del pod: whoami && id && git --version && gcc --version | head -n 1 && date && exit
```

![Creación del YAML con nano, minikube y kubectl]({{ img }}nano_crea_yaml_minikube_kubectl.png)
![Creación del YAML y revisión con cat]({{ img }}creacion_,yaml_y_revisar_cat.png)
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

![Escalado del Deployment a 4 pods]({{ img }}escalado_a_4_pods.png)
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
