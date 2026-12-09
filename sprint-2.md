[Inicio](index.html) · [Distribuciones](distribuciones/) · [Sprint 1](sprint-1.html) · [Sprint 2](sprint-2.html) · [Sprint 3](sprint-3.html) · [Comparativo](comparativo.html) · [Conclusiones](conclusiones.html) · [Declaración de IA](declaracion-ia.html)

# Sprint 2 · Servicios

**Grupo 5** · VM consola `g05-consola` (Fedora Server) · VM gráfica `g05-grafica` (Zorin OS)

## Video del sprint

<iframe width="560" height="315" src="https://www.youtube.com/embed/ID_DEL_VIDEO"
 title="Sprint 2" frameborder="0" allowfullscreen></iframe>

## 1. Usuarios y grupo

**Qué hicimos:** [un usuario por integrante, el grupo `proyecto` y la carpeta `/srv/proyecto`: el grupo lee y escribe, los demás no entran].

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

![id, getent y ls -ld](sprint-2/img/s2-usuarios.png)
![Acceso permitido y acceso negado](sprint-2/img/s2-acceso.png)

**Explicación:** [qué muestra cada captura; quién puede entrar y por qué].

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

![sudo permitido/negado, chmod y chown en g05-consola](sprint-2/img/s2-sudo-permisos.png)

**Explicación:**
* **Grupo `wheel` y `sudo`:** En Fedora, el grupo `wheel` otorga permisos de administrador. `sudo -l -U pablo` confirma privilegios `(ALL) ALL`, mientras que `invitado` queda bloqueado (`is not allowed to run sudo`), aplicando el principio de mínimo privilegio.
* **Permisos (`chmod`):** `640` deja el archivo en `-rw-r-----` (lectura y escritura para el dueño, solo lectura para el grupo y sin acceso para otros). Con `g+w,o-r` se añade escritura al grupo y se mantiene restringido para otros (`-rw-rw----`).
* **Propietario y grupo (`chown`):** `sudo chown pablo:proyecto` asigna el archivo al usuario `pablo` y al grupo colaborativo `proyecto`, verificado en el `ls -l` final.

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
curl -I --connect-timeout 5 http://IP-DE-CONSOLA:8080
date

# En g05-consola: abrir el puerto 8080/tcp de forma permanente
sudo firewall-cmd --permanent --add-port=8080/tcp
sudo firewall-cmd --reload
sudo firewall-cmd --list-all
date

# En g05-grafica: conexión exitosa tras abrir el puerto
curl -I --connect-timeout 5 http://IP-DE-CONSOLA:8080
pkill -f http.server
date
```

![Estado del firewall](sprint-2/img/s2-firewall.png)
![curl que falla](sprint-2/img/s2-curl-falla.png)
![curl que responde](sprint-2/img/s2-curl-ok.png)

**Explicación:** Un puerto (como el `8080`) es el punto lógico por el que un servicio escucha conexiones de red. Al inicio `curl` fallaba porque `firewalld` en Fedora Server bloquea por defecto las conexiones entrantes a puertos no autorizados; al agregar `8080/tcp` con `--permanent` y recargar las reglas (`--reload`), el tráfico desde `g05-grafica` quedó permitido y el servidor respondió.

## 4. Llave SSH y actualización

**Qué hicimos:** [generamos el par de llaves en la gráfica, copiamos la pública a la consola y entramos sin contraseña; actualizamos el sistema].

```bash
ssh-keygen -t ed25519
ssh-copy-id usuario@IP_DE_LA_CONSOLA
ssh usuario@IP_DE_LA_CONSOLA
sudo dnf upgrade
date
```

![Ingreso por llave](sprint-2/img/s2-llave.png)
![Actualización terminada](sprint-2/img/s2-upgrade.png)

**Explicación:** [diferencia entre llave pública y privada].

## 5. Script gráfico
nano ~/organizar_archivos.sh
chmod +x ~/organizar_archivos.sh
bash -n ~/organizar_archivos.sh
~/organizar_archivos.sh

**Qué hace:** [`organizar.sh` clasifica los archivos de una carpeta por tipo]. Código: [`scripts/organizar.sh`](scripts/organizar.sh) y [`scripts/organizar.desktop`](scripts/organizar.desktop).

![Ejecución desde el ícono](sprint-2/img/s2-script-grafico.png)

**Explicación:** [la función, el if y el ciclo, explicados con tus palabras].

## 6. Script de consola

**Qué hace:** [`respaldo.sh` crea un .tar.gz de una carpeta con validaciones]. Código: [`scripts/respaldo.sh`](scripts/respaldo.sh).

```bash
./respaldo.sh /srv/proyecto ~/respaldos ; echo "codigo: $?"
./respaldo.sh /noexiste ~/respaldos ; echo "codigo: $?"
date
```

![Caso que funciona y caso que falla](sprint-2/img/s2-script-consola.png)

**Explicación:** [qué códigos de salida usa y qué significa cada uno].

## 7. Procesos

```bash
ps -eo pid,stat,comm | head
top -b -n 1 | head -n 12
pstree | head
pgrep -l bash
sleep 300 &
renice -n 5 -p PID
kill -STOP PID ; kill -CONT PID ; kill PID
python3 zombi.py &
ps -eo pid,ppid,stat,comm
date
```

![Procesos R, S, T y Z](sprint-2/img/s2-procesos.png)

**Explicación:** [qué significa cada estado R, S, T y Z].

## 8. Docker Engine

```bash
docker version
docker run hello-world
docker info | grep "Docker Root Dir"
df -h /var/lib/docker
date
```

![docker version y hello-world](sprint-2/img/s2-docker.png)
![Docker Root Dir y df](sprint-2/img/s2-docker-datos.png)

**Explicación:** [por qué el grupo docker equivale a ser administrador; por qué los datos van en `/var`].

## Código del sprint

![codigo_sprint2.txt con cat y date](sprint-2/img/s2-codigo.png)

## Errores y soluciones

| Error | Causa | Solución |
|---|---|---|
| [ ] | [ ] | [ ] |
