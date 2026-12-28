# Docker y Kubernetes para desarrolladores: código de los ejemplos

Código de acompañamiento del libro [*Docker y Kubernetes para
desarrolladores*](https://ramonarnau.com/libros/docker-y-kubernetes-para-desarrolladores),
de Ramón Arnau (edición de diciembre de 2026). Todo gira alrededor de
`catalogo`, una API REST en Spring Boot que el libro empaqueta en una
imagen, conecta con PostgreSQL, lleva a un clúster de Kubernetes y
despliega con un flujo de integración continua.

El código se entiende con el libro al lado: aquí están los ficheros, y
en el texto, por qué son así y en qué orden se llega a ellos.

## Qué hay

- `ejemplos/` es la carpeta que cita el libro, en el estado en que la
  deja el último capítulo que la cambia: `ejemplos/catalogo`, la
  aplicación con su `Dockerfile`, sus manifiestos, los *overlays* de
  Kustomize, el *chart* de Helm y el flujo de CI, y `ejemplos/cluster`,
  la infraestructura del clúster de kind.
- `capitulo-NN/` tiene lo que ese capítulo muestra y no es igual en el
  estado final: las versiones anteriores de cada fichero y los
  experimentos que el libro borra al terminar. Dentro, los ficheros
  llevan la ruta que tienen en el proyecto (`k8s/deployment.yaml`,
  `ci/desplegador.yaml`). En la raíz de la carpeta está la versión con
  la que acaba el capítulo, y en `pasos/`, las intermedias, numeradas en
  el orden del texto.

Los capítulos 1 y 6 no tienen carpeta: el 1 solo lleva órdenes, y el
único fichero del 6 es `ejemplos/catalogo/k8s/pod.yaml`.

| Capítulo | En `capitulo-NN/` | En `ejemplos/` |
|---|---|---|
| 1. Contenedores: qué son y por qué existen | — | — |
| 2. Imágenes propias: el Dockerfile | `catalogo/`, el proyecto de la imagen `catalogo:0.1`; `pasos/`, los tres `Dockerfile` anteriores al definitivo | — |
| 3. Redes, volúmenes y configuración | `catalogo/`, el proyecto de la `0.2`, con PostgreSQL, Flyway, `catalogo.env` y `config-local/` | `catalogo/src/`, `catalogo/config-local/` |
| 4. Docker Compose: el entorno de desarrollo | `pasos/1` a `pasos/5`, el `compose.yaml` según crece; `pasos/6`, los tres cambios con los que se prueba `watch` | `catalogo/compose.yaml`, `catalogo/.env` |
| 5. Registros, etiquetas y multiarquitectura | `Dockerfile`, con `$BUILDPLATFORM` | `catalogo/vex.json` |
| 6. Tu primer clúster: kind, kubectl y el Pod | — | `catalogo/k8s/pod.yaml` |
| 7. Deployments: réplicas, actualizaciones y vuelta atrás | `k8s/deployment.yaml` con la `0.3`; `pasos/1`, con la `0.2` | la migración `V3__auriculares.sql` |
| 8. Services e Ingress: cómo llega el tráfico | `pasos/`: el Service como `NodePort` y como `LoadBalancer`, y el reparto canario con Gateway API | `cluster/` (menos `metrics-server.yaml`); en `catalogo/k8s/`, `service.yaml`, `ingress.yaml` y `httproute.yaml` |
| 9. Estado y almacenamiento | `k8s/`: `pvc-prueba.yaml`, `pod-prueba.yaml`, `pod-web.yaml`, `postgres.yaml` y `deployment.yaml` | — |
| 10. Configuración y secretos | `k8s/`: `configmap.yaml`, `deployment.yaml` y `postgres.yaml`; `pasos/`: como variables, con la línea `DEBUG` y con `ConfigMap` inmutables | `catalogo/k8s/secret.yaml` |
| 11. Salud y recursos | `pom.xml` de la `0.4`, `k8s/deployment.yaml`, `eviction.json`; `pasos/`: sondas, apagado, memoria insuficiente y recursos | `configmap.yaml`, `pdb.yaml` y `hpa.yaml` en `catalogo/k8s/`; `cluster/metrics-server.yaml` |
| 12. Pods multicontenedor, Jobs y CronJobs | `k8s/`: `deployment.yaml`, `job-carga.yaml` y `cronjob-copia.yaml`; `pasos/1-sidecar` | `carga-configmap.yaml` y `pvc-copias.yaml` en `catalogo/k8s/` |
| 13. Namespaces, RBAC y seguridad del Pod | `deployment-sin-endurecer.yaml`, `networkpolicy.yaml`; `pasos/1`, el *init* que el `kubelet` rechaza | en `catalogo/k8s/`, `deployment.yaml`, `namespaces.yaml`, `quota.yaml`, `serviceaccount.yaml` y `rbac-lector.yaml` |
| 14. Cuando algo falla: diagnóstico | `informes.yaml`, `debug.json`; `pasos/1`, la petición de CPU imposible | — |
| 15. Helm y Kustomize: empaquetar y variar por entorno | `pasos/1`, el cambio de configuración que se compara con `kubectl diff` | `catalogo/k8s/kustomization.yaml` y `application.properties`, `catalogo/entornos/`, `catalogo/chart/`; `postgres.yaml`, `job-carga.yaml` y `cronjob-copia.yaml` endurecidos |
| 16. Integración y despliegue continuos | `token-desplegador.yaml`; `pasos/`: el flujo antes de la firma, el `Role` al que le falta un permiso y la política con `localhost` | `catalogo/.github/workflows/catalogo.yaml`, `catalogo/ci/`, `Dockerfile`, `pom.xml` y la migración `V4__cable_hdmi.sql` |
| 17. Del clúster local a la nube | `k8s/`: reparto por zonas, Service para EKS y copia a Google Cloud | `catalogo/chart/` |

El flujo de GitHub Actions del capítulo 16 es para leerlo: GitHub solo
lanza los de `.github/workflows/` en la raíz de un repositorio. Para
usarlo, haz de tu copia de `ejemplos/catalogo` un repositorio propio.

## Cómo se usa con el libro

Trabaja en una copia, en la carpeta `mio/`, que git ignora:

```bash
git clone https://github.com/ramonchu/docker-y-kubernetes-para-desarrolladores.git
cd docker-y-kubernetes-para-desarrolladores
mkdir mio
cp -R capitulo-02/catalogo mio/catalogo
cp -R ejemplos/cluster mio/catalogo/cluster
cd mio/catalogo
```

Con `cluster/` dentro de la copia, las órdenes del texto valen tal cual
desde `mio/catalogo`, tanto las de `k8s/…` como las de `cluster/…`.
Desde `ejemplos/catalogo`, esos ficheros están en `../cluster/`.

A partir del capítulo 3, copia `capitulo-03/catalogo` en vez del 2: es
el que ya usa PostgreSQL. Las carpetas de cada capítulo llevan las mismas
rutas que el proyecto y solo lo que cambia, así que para llegar a un
punto concreto se copian encima en orden, desde el primer capítulo que
te falte: las sondas del 11, por ejemplo, necesitan el `ConfigMap`, el
`Secret` y el PostgreSQL del 9 y el 10. Desde la raíz del repositorio:

```bash
cp -R capitulo-11/pasos/1-sondas/. mio/catalogo/
```

### Las imágenes `0.2`, `0.3` y `0.4`

Los manifiestos piden tres versiones de `catalogo`, que se diferencian
en muy poco. Si empiezas por la segunda o la tercera parte, constrúyelas
así desde la raíz del repositorio:

```bash
mkdir -p mio
cp -R capitulo-03/catalogo mio/imagenes
docker build -t catalogo:0.2 mio/imagenes

cp ejemplos/catalogo/src/main/resources/db/migration/V3__auriculares.sql \
  mio/imagenes/src/main/resources/db/migration/
docker build -t catalogo:0.3 mio/imagenes

cp capitulo-11/pom.xml mio/imagenes/
docker build -t catalogo:0.4 mio/imagenes
```

La `0.2` devuelve tres productos; la `0.3` y la `0.4`, cuatro, y la `0.4`
añade Actuator. `ejemplos/catalogo` es el código del final, con la
migración `V4`: devuelve cinco. Ojo con su `compose.yaml`, que conserva
la etiqueta `catalogo:0.2` del capítulo 4: si levantas la pila desde
ahí, esa etiqueta pasa a señalar el código del final.

### Detalles que conviene saber

- `capitulo-14/pasos/1-cpu-imposible` pide más CPU que su límite, y el
  servidor lo rechaza. Sube también el límite a 8 para ver el Pod en
  `Pending`.
- El primer `Dockerfile` del capítulo 2 copia el JAR de `target/`, que
  el `.dockerignore` del final del capítulo deja fuera. En
  `pasos/1-primer-dockerfile` hay un `Dockerfile.dockerignore` que lo
  evita. Desde `capitulo-02/catalogo`:

  ```bash
  ./mvnw package
  docker build -t catalogo:0.1 \
    -f ../pasos/1-primer-dockerfile/Dockerfile .
  ```

- Los manifiestos dependen unos de otros. A mano, el orden que funciona
  desde `ejemplos/catalogo/k8s` es `secret.yaml`, `configmap.yaml`,
  `postgres.yaml`, `serviceaccount.yaml`, `deployment.yaml`,
  `service.yaml`, `ingress.yaml`, `pdb.yaml` y `hpa.yaml`, con Contour y
  `metrics-server` instalados. Desde el capítulo 15, `kubectl apply -k
  entornos/dev` aplica la base entera, y el `Secret` se crea aparte.
- `.env`, `catalogo.env` y `k8s/secret.yaml` llevan la contraseña de
  prueba en claro para que los ejemplos arranquen. En un proyecto real
  no van a Git, como dicen los capítulos 3, 4 y 10.
- `catalogo.localtest.me` es un dominio público que resuelve a
  `127.0.0.1`. Necesita el clúster creado con `cluster/kind.yaml`, que
  ocupa los puertos 80, 443 y 30080 de tu máquina.
- `ci/cosign.pub` y la clave de `ci/politica-firma.yaml` son las del
  libro, y su clave privada no está aquí. Genera tu pareja con `cosign
  generate-key-pair` y cambia la pública en los dos ficheros.
- `ci/local.sh` ejecuta el flujo del capítulo 16 en tu máquina. Su
  cabecera dice qué necesita: el registro local, el `kubeconfig` del
  desplegador, tu clave y Syft, Grype y cosign. Lee antes «Lo que ha
  cambiado desde la edición».
- `metrics-server.yaml` es el manifiesto oficial con la opción
  `--kubelet-insecure-tls` ya añadida, como pide el capítulo 11 para
  kind.

## Requisitos y versiones

Una terminal de macOS o de Linux; en Windows, la de WSL, que no se ha
probado.

| Pieza | Versión del libro | Desde el capítulo |
|---|---|---|
| Docker (cliente y motor) | 29.8 y 29.2 | 1 |
| Java | 25 | 2 |
| Spring Boot | 4.1.1 | 2 |
| Maven, con el `mvnw` del proyecto | 3.9.16 | 2 |
| PostgreSQL | 18 | 3 |
| Docker Compose | 5.5 | 4 |
| Syft y Grype | 1.52 y 0.119 | 5 |
| Kubernetes, en kind | 1.37 (kind 0.33) | 6 |
| Contour y Gateway API | 1.33.7 y 1.3.0 | 8 |
| metrics-server | 0.9.0 | 11 |
| Helm | 4.3 | 15 |
| cosign y Kyverno | 3.1.3 y 1.19 | 16 |

Ningún ejemplo pide una cuenta de pago ni acceso a una nube.

## Comprobar que todo funciona

Las mismas órdenes que ejecuta la integración continua de este
repositorio, desde la raíz y con el JDK 25:

```bash
(cd capitulo-02/catalogo && ./mvnw verify)
(cd capitulo-03/catalogo && ./mvnw verify)
(cd ejemplos/catalogo && ./mvnw verify)
docker build -t catalogo:prueba ejemplos/catalogo
./comprobar-manifiestos.sh
```

`comprobar-manifiestos.sh` no está en el libro. Valida los ficheros de
Compose, los manifiestos contra los esquemas de Kubernetes 1.37, los dos
*overlays* y el *chart*, sin crear ningún clúster.

## Lo que ha cambiado desde la edición

Dos pasos del capítulo 16 dependen de cosas que se actualizan solas.
Comprobado el 28 de diciembre de 2026:

- **El control de vulnerabilidades detiene el flujo.** Grype descarga
  cada día la lista de vulnerabilidades conocidas, y desde que se cerró
  el libro se han publicado varias, altas y críticas, de Tomcat 11.0.26,
  que es la versión que fija el `pom.xml`, y altas de paquetes de la
  imagen base. Es lo que el control tiene que hacer, y la salida es la
  del capítulo: actualizar `tomcat.version` o Spring Boot y volver a
  construir con la imagen base al día. Aquí se dejan las versiones del
  libro.
- **`cosign verify` falla con versiones posteriores.** Con cosign 3.1.3,
  la del libro, `ci/local.sh` verifica la firma; con la 3.1.7 responde
  `no matching signatures exist`, porque la imagen lleva la firma en el
  formato anterior y el SBOM en el nuevo. Usa la 3.1.3 o añade
  `--new-bundle-format=false` a `cosign verify`. El flujo de GitHub fija
  la 3.1.3 y no necesita cambios.

## Diferencias con la edición impresa

El código es el del libro, sin correcciones. Lo que cambia es dónde
está o lo que hubo que añadir para que un fragmento sea un fichero
completo:

- El texto dice de varios ficheros que son experimentos que no van al
  código de acompañamiento (`pvc-prueba.yaml`, `pod-web.yaml`,
  `catalogo-anterior.yaml`, `configmap-1.yaml`…). No están en
  `ejemplos/`, pero sí en la carpeta de su capítulo.
- Cuando el libro muestra solo la parte de un manifiesto que cambia,
  aquí está el fichero entero, con el resto tal como lo dejó el paso
  anterior.
- El `Deployment` final lleva en `kubernetes.io/change-cause` el texto
  «ServiceAccount propia y securityContext», que el capítulo 13 no
  menciona.
- `ci/local.sh` tiene permiso de ejecución, para poder lanzarlo como
  dice el capítulo 16.
- Lo que no es del texto lleva un comentario «Añadido en el
  repositorio»: el `Dockerfile.dockerignore` del capítulo 2 y la
  cabecera de los tres ficheros del 17.
- Del capítulo 17, el Service para EKS y la copia a Google Cloud no se
  han ejecutado, como advierte el texto: solo se ha comprobado que el
  servidor de API los admite. En la copia, los dos contenedores arrancan
  a la vez; resolverlo es el ejercicio 3.
- No está la variante sin claves de la firma (capítulo 16), que el libro
  muestra como fragmento y advierte de que no se ejecutó.

## Licencia

El código de este repositorio se publica con la licencia MIT (ver
`LICENSE`): puedes usarlo, copiarlo y cambiarlo libremente. Los ficheros
de terceros conservan la suya, Apache 2.0 en todos los casos (el texto,
en `LICENSE-APACHE-2.0.txt`): el
envoltorio de Maven (`mvnw` y `mvnw.cmd`) y, en `ejemplos/cluster`,
`contour.yaml`, `gateway-api.yaml` y `metrics-server.yaml`, de los
proyectos Contour, Gateway API y metrics-server. El texto del libro no
forma parte de este repositorio.
