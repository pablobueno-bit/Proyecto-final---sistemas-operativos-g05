[Inicio](../index.html) · [Distribuciones](./) · [Sprint 1](../sprint-1.html) · [Sprint 2](../sprint-2.html) · [Sprint 3](../sprint-3.html) · [Comparativo](../comparativo.html) · [Conclusiones](../conclusiones/) · [Declaración de IA](../declaracion-ia.html)

# Distribuciones Linux

## Zorin OS (VM gráfica · g05-grafica)
* **Uso en el proyecto:** Funciona como la máquina virtual de escritorio principal en VirtualBox (`g05-grafica`), desplegada con Zorin OS Core 18.1 (lanzado el 15 de abril de 2026, con actualizaciones de seguridad hasta el 1 de junio de 2029). Se instaló con particionado manual (`/`, `swap` y `/home`) y se le asignaron 4096 MB (4 GB) de RAM para garantizar fluidez en el entorno gráfico, evitar el uso excesivo de memoria de intercambio y contar con margen suficiente para ejecutar el motor de Docker y sus contenedores sin degradar el rendimiento.
* **Características y software:** Utiliza el entorno gráfico GNOME Shell y, al estar basado directamente en Ubuntu 24.04 LTS (Noble), emplea el gestor de paquetes `apt`. Sobre esta máquina se instaló Docker Engine (`docker-ce`, `docker-ce-cli` y `containerd.io`) desde el repositorio oficial de Docker para Ubuntu.

## Fedora Server (VM consola · g05-consola)
* **Uso en el proyecto:** Cumple el rol de máquina virtual de consola y servidor en VirtualBox (`g05-consola`), ejecutando Fedora Server 45 (`x86_64`, lanzado el 3 de noviembre de 2026 y con soporte de seguridad hasta el 8 de diciembre de 2027). Se configuró en modo texto para optimizar recursos y se instaló mediante Anaconda con particionado manual (compatible con particiones estándar, volúmenes lógicos LVM, Btrfs o arreglos RAID).
* **Características y software:** Todo el trabajo se realiza por terminal. Al pertenecer a la familia Fedora/RPM, utiliza el gestor de paquetes `dnf`, mediante el cual se agregó el repositorio oficial de Docker para instalar Docker Engine (`docker-ce`, `docker-ce-cli` y `containerd.io`) y trabajar con contenedores basados en imágenes oficiales como `fedora:45`.

## Ubuntu
* **Uso en el proyecto:** No se utiliza como máquina virtual independiente ni requiere instalador o particionado de disco; su papel en el montaje es servir únicamente como imagen base para los contenedores en Docker mediante `FROM ubuntu:24.04` (o `FROM ubuntu:noble`), compartiendo el kernel de la VM donde corre Docker. Se eligió Ubuntu 24.04 LTS (Noble Numbat, lanzado el 25 de abril de 2024, con soporte estándar hasta mayo de 2029 y hasta abril de 2034 con Ubuntu Pro/ESM) por ser además la base directa de Zorin OS 18.1, distribución que no cuenta con imagen propia en Docker Hub.
```[cite: 2, 3, 4, 5]
