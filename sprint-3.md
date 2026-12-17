[Inicio](index.html) · [Distribuciones](distribuciones/) · [Sprint 1](sprint-1.html) · [Sprint 2](sprint-2.html) · [Sprint 3](sprint-3.html) · [Comparativo](comparativo.html) · [Conclusiones](conclusiones.html) · [Declaración de IA](declaracion-ia.html)

# Sprint 3 · Contenedores y Orquestación (Kubernetes)

**Grupo 5** · VM consola `g05-consola` (Fedora Server) · VM gráfica `g05-grafica` (Zorin OS)

## Video del sprint

<iframe width="560" height="315" src="https://www.youtube.com/embed/ID_DEL_VIDEO"
 title="Sprint 3" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe>

[Ver video en YouTube](https://youtu.be/ID_DEL_VIDEO)

## 1. Contenedores, imágenes personalizadas y volúmenes (Docker)

**Qué hicimos:** Construimos una imagen personalizada con `Dockerfile` partiendo de la imagen base asignada en Fedora Server, instalando `git`, `curl`, un editor y un compilador con `dnf`, creando un usuario sin permisos de administrador y comentando cada instrucción del `Dockerfile`; además probamos el ciclo de vida del contenedor interactivo y el uso de volúmenes para persistir datos.

```bash
cat Dockerfile
docker build -t app-g05:v1 .
docker images
docker run -it --name cont-g05 app-g05:v1 bash
docker ps -a
docker exec cont-g05 whoami
docker logs cont-g05
docker inspect cont-g05
docker stop cont-g05
docker rm cont-g05
docker volume create datos_g05
docker run -d --name web-g05 -p 8081:80 -v datos_g05:/usr/share/nginx/html app-g05:v1
docker ps
docker volume ls
date

![Construcción de imagen y contenedor](img/s3-docker-build.png)
![Volúmenes y contenedor activo](img/s3-docker-volumen.png)

**Explicación:** [qué hace el `Dockerfile`, por qué usamos un volumen para persistir datos aunque el contenedor se elimine y qué puertos se expusieron].

## 2. Despliegue multicontenedor con Docker Compose

**Qué hicimos:** [orquestación de dos o más servicios —por ejemplo aplicación web y base de datos— mediante `docker-compose.yml` en una red aislada].

```bash
docker compose up -d
docker compose ps
docker network ls
curl -I http://localhost:8081
date
```

![Servicios activos con Docker Compose](img/s3-compose.png)

**Explicación:** [cómo se comunican los servicios por nombre dentro de la red de Compose y qué ventajas tiene frente a ejecutar cada `docker run` por separado].

## 3. Clúster de Kubernetes (Instalación y verificación)

**Qué hicimos:** [instalación y arranque del clúster local —Minikube / K3s / Kind— y verificación de nodos y componentes del sistema].

```bash
kubectl version --client
kubectl cluster-info
kubectl get nodes -o wide
kubectl get pods -A
date
```

![Estado del clúster y nodos](img/s3-k8s-nodos.png)

**Explicación:** [qué componente actúa como plano de control y nodo trabajador, y el estado `Ready` del clúster].

## 4. Deployments, Pods y réplicas en Kubernetes

**Qué hicimos:** [creación de un `Deployment` con múltiples réplicas, verificación de Pods y prueba de autorrecuperación (self-healing) al eliminar un Pod].

```bash
kubectl apply -f deployment.yaml
kubectl get deployments
kubectl get pods -o wide
kubectl delete pod NOMBRE_DEL_POD
kubectl get pods
date
```

![Deployment y réplicas activas](img/s3-k8s-deployment.png)
![Autorrecuperación tras borrar un Pod](img/s3-k8s-selfhealing.png)

**Explicación:** [diferencia entre un Pod y un Deployment, y por qué Kubernetes levanta automáticamente un Pod nuevo al borrar uno existente].

## 5. Servicios y exposición de la aplicación (Service / NodePort)

**Qué hicimos:** [exposición del Deployment mediante un recurso `Service` (`NodePort` o `ClusterIP`) y prueba de acceso HTTP].

```bash
kubectl apply -f service.yaml
kubectl get services
curl -I http://IP_DEL_NODO:PUERTO_NODEPORT
date
```

![Servicio activo y respuesta HTTP](img/s3-k8s-service.png)

**Explicación:** [por qué se necesita un `Service` si las IPs de los Pods cambian cada vez que se recrean].

## 6. Escalado y actualización (Rollout)

**Qué hicimos:** [escalado horizontal de réplicas y actualización de versión de la imagen sin caída del servicio].

```bash
kubectl scale deployment app-g05 --replicas=4
kubectl get pods
kubectl set image deployment/app-g05 contenedor=nginx:alpine
kubectl rollout status deployment/app-g05
date
```

![Escalado y rollout completado](img/s3-k8s-escalado.png)

**Explicación:** [cómo distribuye Kubernetes la carga entre las nuevas réplicas y cómo gestiona la actualización progresiva].

## Código del sprint

![codigo_sprint3.txt con cat y date](img/s3-codigo.png)

## Errores y soluciones

| Error | Causa | Solución |
|---|---|---|
| [ ] | [ ] | [ ] |
