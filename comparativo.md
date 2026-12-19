[Inicio](index.html) · [Distribuciones](distribuciones/) · [Sprint 1](sprint-1.html) · [Sprint 2](sprint-2.html) · [Sprint 3](sprint-3.html) · [Comparativo](comparativo.html) · [Conclusiones](conclusiones.html) · [Declaración de IA](declaracion-ia.html) · [Sustentación sprint-3](sustemtacion_sprint-3.html) 

# Comparativo Técnico de Distribuciones Linux

**Grupo 5** · Análisis de las distribuciones empleadas en el proyecto: **Zorin OS**, **Fedora Server** y **Ubuntu**.

## Tabla comparativa general

| Criterio técnico | Zorin OS (`g05-grafica`) | Fedora Server (`g05-consola`) | Ubuntu |
| --- | --- | --- | --- |
| **Familia / Base** | Debian / Ubuntu | Red Hat (RHEL upstream) | Debian |
| **Enfoque principal** | Escritorio y entorno gráfico amigable | Servidor, administración por consola y servicios | Uso general (escritorio y servidor) |
| **Interfaz predeterminada** | Entorno gráfico (GNOME personalizado) | Sin interfaz gráfica (TTY / SSH) | GNOME (Desktop) o consola (Server) |
| **Gestor de paquetes** | `apt` / `dpkg` (paquetes `.deb`) + Flatpak/Snap | `dnf` / `rpm` (paquetes `.rpm`) | `apt` / `dpkg` (paquetes `.deb`) + Snap |
| **Firewall por defecto** | UFW (`ufw`) | Firewalld (`firewall-cmd`) | UFW (`ufw`) |
| **Grupo de administración (`sudo`)** | `sudo` | `wheel` | `sudo` |
| **Consumo base de RAM y disco** | Mayor consumo por el entorno gráfico y aplicaciones de usuario | Bajo consumo; recursos dedicados a servicios y contenedores | Moderado en Desktop; bajo en edición Server |
| **Ciclo de actualizaciones** | Basado en versiones LTS de Ubuntu (alta estabilidad) | Ciclo rápido (~6 meses) con paquetes y kernels recientes | Versiones semestrales y LTS cada 2 años |

## Análisis por escenario de uso

* **Entorno gráfico y pruebas de usuario (`Zorin OS`):** Resulta ideal para tareas que requieren navegador web, editores visuales, lanzadores `.desktop` y verificación de conectividad hacia otras máquinas mediante clientes gráficos o terminal integrada.
* **Servidor y administración remota (`Fedora Server`):** Al prescindir de interfaz gráfica, reduce el consumo de memoria y CPU en VirtualBox, facilitando la gestión de usuarios, permisos, reglas de `firewalld`, acceso por llaves SSH y despliegue de contenedores.
* **Ecosistema y compatibilidad (`Ubuntu`):** Sirve como referencia estándar en entornos de desarrollo y despliegue en la nube por su amplia documentación y soporte nativo para herramientas de contenerización y orquestación.

## Síntesis de elección para el proyecto

La combinación de **Zorin OS** como cliente/estación gráfica y **Fedora Server** como nodo servidor permite contrastar dos familias distintas de Linux (`Debian/Ubuntu` vs. `Red Hat/Fedora`), evidenciando diferencias reales en gestión de paquetes (`apt` vs. `dnf`), grupos de privilegios (`sudo` vs. `wheel`) y administración de cortafuegos (`ufw` vs. `firewalld`).
