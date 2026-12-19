[Inicio](index.html) · [Distribuciones](distribuciones/) · [Sprint 1](sprint-1.html) · [Sprint 2](sprint-2.html) · [Sprint 3](sprint-3.html) · [Comparativo](comparativo.html) · [Conclusiones](conclusiones.html) · [Declaración de IA](declaracion-ia.html) · [Sustentación sprint-3](sustemtacion_sprint-3.html) 

# Conclusiones del Proyecto

**Grupo 5** · Sistemas Operativos (750001C)

## Conclusiones técnicas generales

* **Virtualización y administración base:** El aprovisionamiento manual de `g05-grafica` (Zorin OS) y `g05-consola` (Fedora Server) permitió comprender desde cero el particionado de disco, la configuración de adaptadores de red y el uso de instantáneas (`instalacion-limpia`) para asegurar entornos reproducibles y recuperables ante fallos.
* **Seguridad, permisos y automatización:** La gestión granular de usuarios y grupos (`proyecto`, `wheel`), permisos (`chmod`, `chown`), reglas de `firewalld` y acceso por llaves SSH (`ed25519`) demostró cómo asegurar un servidor en red, mientras que los scripts en Bash (`organizar.sh` y `respaldo.sh`) automatizaron tareas repetitivas con validación de errores.
* **Contenedores y orquestación:** El paso de máquinas virtuales tradicionales a contenedores con **Docker** y su posterior orquestación en **Kubernetes** evidenció las ventajas de empaquetar servicios junto con sus dependencias, persistir datos mediante volúmenes y delegar al orquestador el escalado y la autorrecuperación de Pods ante caídas.
* **Documentación técnica y trabajo colaborativo:** Centralizar las evidencias, bitácoras de errores y scripts en GitHub Pages consolidó una metodología ordenada que integra la administración de infraestructura con la documentación verificable de cada sprint.

## Conclusiones individuales

### Pablo Bueno
* El montaje y administración de las máquinas virtuales permitió afianzar en la práctica el manejo de redes, permisos, cortafuegos, servicios y despliegues de contenedores en Linux, resolviendo incidencias reales mediante diagnóstico en consola y pruebas funcionales.

### Kevin Valencia
* La estructuración, validación visual de evidencias y publicación del sitio en GitHub Pages permitió articular todo el trabajo técnico del grupo en una documentación clara, reproducible y navegable, verificando cada prueba y configuración realizada a lo largo de los tres sprints.
