# Reproduccion de un Microservicio de riesgo reproduccion

Microservicio correspondiente al **caso 03 - StreamVerse**, Plataforma de streaming desarrollada para la **Evaluación Parcial N°1** de Ingeniería DevOps.

El servicio administra la información y la lógica asociada al dominio de **Reproducción**, aplicando principios de arquitectura de microservicios, integración continua, control de versiones y automatización de pruebas.

| Categoría | Tecnologías |
|-----------|-------------|
| Stack | Spring Boot 3.3 · Java 21 · Maven · Spring Data JPA · H2 · springdoc-openapi |
| Calidad | JaCoCo cobertura LINE 100% · Cucumber (BDD) alineado a endpoints REST |
| Entrega | Docker / Docker Compose |

---

## 🚀 Estrategia DevOps y Gestión del Repositorio

### 1. Estrategia de Branching: GitFlow (IE1)
Se selecciona **GitFlow** como estrategia de control de versiones debido a que el proyecto requiere un ciclo de vida estructurado con aislamiento total de nuevas funcionalidades (`feature/`), integración continua activa (`develop`), entregas estables a producción (`main`) y resolución rápida de incidentes en producción (`hotfix/`) sin interferir con el desarrollo en marcha.

### 2. Convención de Ramas y Commits (IE5)
* **Naming de Ramas:**
  * `main`: Código estable de producción.
  * `develop`: Base para integración continua.
  * `feature/<nombre>`: Nuevas características (ej. `feature/add-logging`).
  * `hotfix/<nombre>`: Parches críticos desde main (ej. `hotfix/fix-null-pointer`).
* **Conventional Commits:** Formato obligatorio `<tipo>(<alcance>): <descripción>`
  * `feat`: Nuevas funcionalidades.
  * `fix`: Correcciones de errores.
  * `docs`: Cambios en documentación.
  * `chore`: Configuración o mantenimiento.

### 3. Flujo de Merge y Code Review (IE2)
* Ningún cambio entra directamente a `main` o `develop`.
* Todo cambio se integra mediante **Pull Request (PR)** requiriendo al menos 1 revisión/aprobación por un par.

---

## Responsabilidad del microservicio (SRP)

Este microservicio administra exclusivamente los datos y la lógica correspondiente al dominio de Reproducción de StreamVerse, respetando el **Principio de Responsabilidad Única (SRP)**.
Utiliza una base de datos **H2 en memoria** independiente (un solo microservicio por base), manteniendo el aislamiento de los datos del dominio y evitando dependencias directas con bases de datos de otros servicios.

## Pagina de presentacion

Al ejecutar el servicio, `http://localhost:8080/` muestra la pagina de presentacion del microservicio con documentacion y enlaces a:

- **Swagger UI**: `/swagger-ui/index.html`
- **OpenAPI (yaml)**: `/v3/api-docs.yaml`
- **ReDoc**: `/redoc.html`
- **H2 Console**: `/h2-console`

## Endpoints

| Metodo | Ruta | Descripcion |
|--------|------|-------------|
| GET | `/api/reproducciones` | Lista todos los recursos |
| GET | `/api/reproducciones/{id}` | Obtiene un recurso por id |
| POST | `/api/reproducciones` | Crea un recurso |
| PUT | `/api/reproducciones/{id}` | Actualiza un recurso |
| DELETE | `/api/reproducciones/{id}` | Elimina un recurso |

##  Estrategia DevOps y Flujo de Trabajo

### 1. Modelo de Ramificación: GitFlow
Se adoptó el modelo **GitFlow** como estrategia de ramificación para mantener un desarrollo ordenado, trazable y predecible. Esto permite desarrollar nuevas funcionalidades de manera aislada mediante ramas (`feature/`), mantener un entorno de integración continua siempre activo (`develop`), mantener las versiones estables en (`main`) y aplicar correcciones de emergencia (`hotfix/`) sin interferir con el trabajo diario.

### 2. Convención para Ramas y Commits
* **Organización de Ramas:**
  * `main`: Producción y versiones estables.
  * `develop`: Integración continua de nuevas características.
  * `feature/<funcionalidad>`: Desarrollo de cambios específicos (ej. `feature/add-metrics`).
  * `hotfix/<incidencia>`: Correcciones críticas desde main (ej. `hotfix/fix-null-pointer`).
* **Mensajes de Commit (Standard Conventional Commits):**
  Usamos el formato `<tipo>(<alcance>): <descripción>`
  * `feat`: Nuevas características.
  * `fix`: Corrección de errores.
  * `docs`: Documentación.
  * `chore`: Mantenimiento y configuración del proyecto.

### 3. Flujo de Integración y Revisión de Código
Como estrategia de trabajo
* No se realizan modificaciones directamente sobre las ramas principales (`main` o `develop`).
* Los cambios se desarrollan en ramas independientes.
* Cada integración debe realizarse mediante un **Pull Request (PR)**
* Los Pull Requests ejecutan automaticamente las varlidaciones configuradas en **GitHub Actions**
* Los cambios se fusionan una vez que las validaciones correspondientes se completan correctamente
Este flujo permite mantener trazabilidad sobre las modificaciones realizadas y detectar problemas antes de incorporar código a las ramas principales.

---

## Documentacion del proyecto

La documentacion completa esta en la carpeta [`docs/`](docs/):

- [`docs/00_Resumen.md`](docs/00_Resumen.md) El proposito, responsabilidad y tecnologias
- [`docs/01_Arquitectura.md`](docs/01_Arquitectura.md) Los componentes, arquitectura y patrones
- [`docs/02_API.md`](docs/02_API.md)  contrato REST y ejemplos curl
- [`docs/03_Pruebas.md`](docs/03_Pruebas.md) Los tests unitarios, cobertura y Cucumber
- [`docs/04_Despliegue.md`](docs/04_Despliegue.md)
- [`docs/05_Justificacion.md`](docs/05_Justificacion.md) La justificacion del servicio: RF/RNF/seguridad cubiertos, stack y por que de cada tecnologia AWS
- [`docs/diagramas/`](docs/diagramas/)  C4 (contexto, contenedores, componentes), secuencia e infraestructura AWS Docker, Docker Compose e integración

## Como ejecutar localmente

```bash
mvn spring-boot:run
```

## Como ejecutar con Docker

```bash
docker compose up --build
# http://localhost:8080
```

## Como ejecutar las pruebas

```bash
mvn test      # Pruebas unitarias y Cucumber
mvn verify    # Verificación de cobertura JaCoCo
```

---

## Declaración de Uso Ético de IA e Integridad Académica

En cumplimiento con los lineamientos de la evaluación, se declara que las herramientas de inteligencia artificial (especificamente Gemini y Chatgpt) fueron empleadas exclusivamente como apoyo técnico para la mejora de redacción en la documentación, formato de archivos Markdown/UTF-8 y consulta de sintaxis de comandos en la terminal. Toda la lógica del pipeline de CI/CD, la resolución de conflictos en GitFlow, la ejecución de comandos y las decisiones técnicas presentadas en este repositorio fueron analizadas, ejecutadas y validadas de forma directa.

---

## Reflexión Personal Jorge Alvarez

Abordar este proyecto de DevOps con un microservicio real significó un cambio de mentalidad importante. Más allá de que el código Java ya viniera estructurado, el verdadero desafío fue en entender que el valor de un software no es solo que funcione en local, sino cómo se integra y despliega de forma segura. Durante el desarrollo, lo que más me marcó fue aplicar GitFlow en la práctica. Enfrentar la resolución manual de conflictos al hacer los merges entre ramas me ayudó a entender por qué existen estas metodologías en la industria y la importancia crítica de la trazabilidad a la hora de agregar nuevas funcionalidades. Ver cómo GitHub Actions automatizaba la compilación en Java 21 y la verificación de JaCoCo al 100% en cada Pull Request me dio una visión clara de lo que es la Integración Continua en un entorno profesional. 
Me quedo con un aprendizaje práctico sólido sobre administración de repositorios, estandarización de commits y automatización, entendiendo que la disciplina en el flujo de trabajo es lo que realmente garantiza la calidad en el desarrollo de software.
Firmado:  
Jorge Alvarez — Estudiante de Ingeniería DevOps  
Fecha: 05-09-2026

## Reflexión Personal Pamela Albanese

Este proyecto me ayudó a entender DevOps de una manera mucho más práctica, ya que varios conceptos que antes conocía principalmente desde la teoría tuvimos que aplicarlos realmente.
Una de las partes que más aprendizaje me dejó fue trabajar con GitFlow. Si bien por complicaciones personales no pude hacer integraciones directamente, pero en el trabajo de equipo, mantuve comunicación constante y fui testigo del proceso, junto a esto y a otros proyectos académicos, que se tuvo que practicar integración, me ha ayudado a entender la importancia de mantener organizados los cambios cuando varias personas trabajan sobre un mismo proyecto.
También me llamó bastante la atención ver GitHub Actions funcionando y cómo procesos como la compilación, las pruebas y la revisión de cobertura con JaCoCo podían ejecutarse automáticamente en cada Pull Request. Esto me permitió entender mucho mejor cómo funciona la Integración Continua en la práctica.
Creo que lo principal que me llevo de este trabajo es entender que desarrollar software no es solamente programar y lograr que funcione, sino también organizar bien el proceso, controlar los cambios y automatizar tareas para evitar errores. Hubo cosas que tuve que ir entendiendo mientras avanzaba, pero justamente eso me ayudó a aterrizar varios conceptos que antes conocía principalmente desde la teoría.
Firmado:  
Pamela Albanese — Estudiante de Ingeniería DevOps  
Fecha: 05-09-2026


---

# Evaluación Parcial N°2 — Pipeline CI/CD

## 1. Integración continua con GitHub Actions

El pipeline se encuentra configurado en `.github/workflows/ci.yml`.

Se ejecuta automáticamente cuando se realiza un push a `develop` o `main`, y cuando se crea o actualiza un Pull Request hacia estas ramas.

### Etapas del pipeline

1. **Preparación:** descarga el código y configura Java 21 con Maven.
2. **Pruebas:** ejecuta las pruebas automatizadas y verifica la cobertura con JaCoCo.
3. **Análisis de calidad:** ejecuta SonarQube Cloud y comprueba el Quality Gate.
4. **Construcción Docker:** construye una imagen identificada con el SHA del commit.
5. **Despliegue simulado:** levanta el microservicio mediante Docker Compose.
6. **Verificación:** comprueba que el contenedor alcance un estado saludable.

### Diagrama del pipeline CI/CD

```mermaid
flowchart TD
    A["Push o Pull Request"] --> B["GitHub Actions"]
    B --> C["Configurar Java 21 y Maven"]
    C --> D["Pruebas JUnit y cobertura JaCoCo"]
    D --> E{"¿Pruebas y cobertura aprobadas?"}
    E -->|No| F["Pipeline detenido"]
    E -->|Sí| G["Análisis SonarQube Cloud"]
    G --> H{"¿Quality Gate aprobado?"}
    H -->|No| F
    H -->|Sí| I["Construir imagen Docker con SHA"]
    I --> J["Desplegar con Docker Compose"]
    J --> K{"¿Healthcheck saludable?"}
    K -->|No| F
    K -->|Sí| L["Pipeline completado"]
```

---

## 2. Contenedores Docker

El proyecto utiliza un `Dockerfile` multi-stage, que separa la compilación y la ejecución del microservicio.

- **Primera etapa:** utiliza Maven y Java 21 para compilar la aplicación.
- **Segunda etapa:** utiliza una imagen Java 21 JRE basada en Alpine para ejecutar el archivo JAR.
- **Seguridad:** ejecuta la aplicación con un usuario sin privilegios (`appuser`).
- **Puerto:** expone el puerto 8080.

La imagen se construye automáticamente desde GitHub Actions, utilizando el SHA del commit para identificar la versión generada.

---

## 3. Pruebas automatizadas

El microservicio utiliza pruebas automatizadas con JUnit y Maven.

El pipeline ejecuta el siguiente comando:

```bash
mvn -B clean verify
```

Este comando permite ejecutar las pruebas, generar el reporte de JaCoCo y verificar la cobertura mínima configurada.

### Resultados verificados

- 20 pruebas ejecutadas correctamente.
- Cobertura de líneas del 100 % en las clases incluidas en la verificación de JaCoCo.
- Reporte de cobertura disponible en `target/site/jacoco/jacoco.xml`.

Si una prueba falla o no se cumple la cobertura mínima, el pipeline se detiene y no continúa con las siguientes etapas.

---

## 4. Seguridad y calidad del código

### SonarQube Cloud

Se integró SonarQube Cloud al pipeline para analizar el código y verificar el cumplimiento del Quality Gate.

La integración utiliza:

- El secreto `SONAR_TOKEN` configurado en GitHub.
- El análisis mediante Maven.
- El reporte de cobertura generado por JaCoCo.
- La opción `-Dsonar.qualitygate.wait=true`.

Esta última configuración permite que GitHub Actions espere el resultado del Quality Gate.

Si el análisis falla o el Quality Gate no se aprueba, el pipeline se detiene antes de construir y desplegar la imagen Docker.

En la ejecución verificada se obtuvo el resultado:

`QUALITY GATE STATUS: PASSED`

### Dependabot

Se configuró `.github/dependabot.yml` para revisar semanalmente las actualizaciones de dependencias.

La configuración incluye:

- **Maven:** revisión de dependencias del proyecto.
- **GitHub Actions:** revisión de versiones de las acciones utilizadas en el pipeline.

Ambas revisiones están programadas con frecuencia semanal (`weekly`).

### Política de bloqueo

El pipeline impide continuar con la construcción y el despliegue cuando:

- Fallan las pruebas automatizadas.
- No se cumple la cobertura mínima configurada.
- Falla el análisis de SonarQube o su Quality Gate.

---

## 5. Despliegue automatizado y trazabilidad

El despliegue se ejecuta automáticamente después de superar las verificaciones de pruebas y calidad.

### Construcción de la imagen

GitHub Actions construye una imagen Docker utilizando el SHA del commit:

```bash
docker build -t duoc/caso03-reproduccion:${GITHUB_SHA} .
```

Esto permite relacionar la imagen construida con una versión específica del código.

### Despliegue simulado

La imagen construida recibe también la etiqueta utilizada por Docker Compose:

```bash
docker tag duoc/caso03-reproduccion:${GITHUB_SHA} duoc/caso03-reproduccion:1.0.0
```

Posteriormente, se ejecuta:

```bash
docker compose up -d --no-build
```

El parámetro `--no-build` permite utilizar la imagen ya construida, evitando generar otra durante el despliegue.

### Verificación del despliegue

El pipeline revisa el estado del contenedor mediante su healthcheck.

Si el servicio alcanza el estado `healthy`, la verificación se completa correctamente.

Si el servicio presenta errores o no alcanza el estado saludable dentro del tiempo establecido, el pipeline falla.

### Trazabilidad

Los cambios y resultados pueden consultarse mediante:

- Historial de commits y Pull Requests.
- Ejecuciones de GitHub Actions.
- Resultados de las pruebas y análisis de calidad.
- Identificación de la imagen Docker mediante el SHA del commit.
- Registros del despliegue simulado.

**Importante:** el despliegue se realiza en el entorno temporal de GitHub Actions y no corresponde a un despliegue permanente en producción.

---

## 6. Orquestación con Docker Compose

Se utiliza `docker-compose.yml` para configurar y ejecutar el microservicio en un contenedor.

La configuración incorpora:

- Exposición del puerto 8080.
- Límites y reservas de recursos.
- Política de reinicio `unless-stopped`.
- Healthcheck para verificar el estado de la aplicación.
- Ejecución del servicio mediante una imagen Docker.

### Recursos configurados

| Recurso | Reserva | Límite |
|---------|---------|--------|
| CPU | 0.25 | 0.75 |
| Memoria | 256 MB | 512 MB |

### Healthcheck

El servicio utiliza una comprobación de salud con los siguientes parámetros:

- Intervalo: 30 segundos.
- Tiempo máximo de respuesta: 5 segundos.
- Reintentos: 3.
- Período inicial de espera: 40 segundos.

La configuración permite comprobar el funcionamiento del microservicio durante el despliegue simulado.

Actualmente se utiliza una instancia del contenedor, con límites de recursos definidos.

---

## 7. Verificación del pipeline

Durante las pruebas de integración se verificó:

- Ejecución correcta de las pruebas automatizadas.
- Generación y validación de cobertura JaCoCo.
- Análisis de SonarQube Cloud aprobado.
- Construcción de la imagen Docker.
- Despliegue simulado con Docker Compose.
- Verificación satisfactoria del healthcheck.
- Ejecución completa de GitHub Actions con resultado exitoso.

Las evidencias de ejecución se encuentran en la pestaña **Actions** del repositorio.

---

## 8. Declaración de uso de IA

Durante esta evaluación utilizamos ChatGPT como apoyo para aclarar dudas, comprender algunos conceptos, revisar configuraciones y mejorar la documentación. También nos ayudó a proponer soluciones técnicas, que posteriormente revisamos y verificamos en el proyecto, además de permitirnos profundizar nuestro aprendizaje a través de la interacción.

---

## 9. Reflexiones individuales - PAMELA ALBANESE - 06/11/2026

Sigo manteniendo mi postura de la evaluación anterior, pero esta vez agregaría que me parece impresionante darme cuenta de cómo acciones que pueden parecer tan pequeñas son capaces de prevenir grandes problemas que podrían presentarse en un entorno de producción.

También destaco el trabajo en equipo y la coordinación que logramos mantener durante esta evaluación, considerando que ambos tenemos responsabilidades y situaciones personales fuera del ámbito académico que debemos compatibilizar con nuestros estudios.

## 10. Reflexión - Jorge Alvarez - 06/11/2026  

Enfrentar la entrega del microservicio `reproduccion-svc` me permitió consolidar el paso de la teoría a la práctica en un entorno DevOps real. El principal valor no estuvo solo en el código Java 21, sino en asegurar la infraestructura, la calidad y la automatización del despliegue.

Resolver los conflictos de integración en GitFlow como el ajuste de codificación UTF-8 y la limpieza del `pom.xml` al fusionar `feature/docker-setup` con `develop` reafirmamos la importancia del control de versiones. Además, la creación del `Dockerfile` multietapa con usuario no-root (`appuser`) y la orquestación en `docker-compose.yml` me permitieron aplicar estándares profesionales de contenerización y seguridad.

---

# Evaluación Parcial N°3 — Observabilidad, seguridad y cumplimiento

## 1. Pipeline CI/CD integrado

Se incorporaron controles de seguridad al pipeline de la
evaluación anterior, junto con el despliegue condicionado
en Kubernetes (k3s) sobre Azure.

### Diagrama del pipeline

```mermaid
flowchart TD
    A[Push o Pull Request] --> B[Auditoria Gitleaks y Trivy]
    B --> C{Auditoria aprobada?}
    C -->|No| X[Pipeline detenido]
    C -->|Si| D[Pruebas y cobertura JaCoCo]
    D --> E{Pruebas aprobadas?}
    E -->|No| X
    E -->|Si| F{PR o push a main?}
    F -->|Si| G[SonarCloud Quality Gate]
    G --> H{Quality Gate aprobado?}
    H -->|No| X
    H -->|Si| I[Construccion Docker]
    F -->|No| I
    I --> J[Docker Compose y Healthcheck]
    J --> K{Servicio saludable?}
    K -->|No| X
    K -->|Si| L{Push a main?}
    L -->|No| M[CI completado sin despliegue]
    L -->|Si| N[Aprobacion manual production]
    N -->|Rechazada| X
    N -->|Aprobada| O[Construccion y publicacion en GHCR]
    O --> P[Despliegue en Kubernetes con SHA]
    P --> Q[Verificacion de recursos y rollout]
    Q --> R[Monitoreo Prometheus y Grafana]
```
## 2. Políticas de seguridad y cumplimiento

| Política | Herramienta | Mecanismo de verificación |
|---|---|---|
| Protección del código fuente | GitHub Branch Protection | Pull Request y checks obligatorios en main. |
| Prevención de exposición de secretos | Gitleaks | Bloqueo del pipeline al detectar secretos. |
| Control de vulnerabilidades críticas | Trivy | Escaneo del sistema de archivos y bloqueo ante vulnerabilidades críticas detectadas. |
| Calidad y seguridad del código | SonarQube Cloud | Quality Gate obligatorio en PR y main. |
| Integridad de herramientas | SHA-256 y HTTPS | Verificación de archivos descargados antes de su instalación. |
| Calidad de las pruebas | JUnit y JaCoCo | Ejecución de pruebas y validación de cobertura. |
| Actualización de dependencias | Dependabot | Revisión semanal de dependencias. |
| Control de despliegue | GitHub Environments | Aprobación manual en el entorno production. |
| Trazabilidad de versiones | GitHub SHA y GHCR | Identificación de la imagen mediante el commit validado. |
| Disponibilidad del servicio | Docker Healthcheck y Kubernetes | Verificación de salud y estado del despliegue. |
| Observabilidad | Prometheus y Grafana | Recolección de métricas y visualización mediante dashboards. |

## 3. Auditoría de seguridad automatizada

Se incorporó el script `audit/security-audit.sh`, ejecutado
automáticamente mediante GitHub Actions.

- Gitleaks: detección de secretos expuestos.
- Trivy: detección de vulnerabilidades críticas en el sistema de archivos.

Si alguna herramienta devuelve un error, el pipeline se
detiene y no continúa con las etapas posteriores.

### Pruebas realizadas

| Prueba | Resultado |
|---|---|
| Ejecución inicial de la auditoría | Aprobada |
| Incorporación de un secreto ficticio | Detectado por Gitleaks |
| Bloqueo de la auditoría | Exit code 1 |
| Ejecución de build-and-test | Omitida (Skipped) |
| Eliminación del secreto ficticio | Realizada |
| Recuperación del pipeline | Aprobada |
| Quality Gate después de las correcciones | Aprobado |

Las evidencias se encuentran en GitHub Actions, en las
ejecuciones realizadas sobre la rama
`feature/compliace-security`.

La prueba permitió comprobar que la detección de un secreto
impide continuar con las etapas posteriores del CI.

La ejecución #69 de GitHub Actions en main validó el
despliegue condicionado tras superar los controles y
recibir la aprobación manual. La prueba del secreto
ficticio verificó el bloqueo de las etapas posteriores
del CI, no un intento de despliegue en main.

## 4. Protección de ramas y control de despliegue

### Protección de main

Se configuraron reglas de protección para impedir la
integración de cambios sin un Pull Request y sin aprobar
los siguientes controles obligatorios:

- Auditoria de seguridad.
- build-and-test.
- SonarCloud Code Analysis.

También se deshabilitó la posibilidad de omitir las reglas
de protección configuradas.

### Despliegue controlado en producción

El archivo `cd-k8s.yml` se configuró como un workflow
reutilizable mediante `workflow_call`.

El despliegue requiere:

- Auditoría de seguridad aprobada.
- Pruebas y cobertura aprobadas.
- Quality Gate aprobado.
- Verificación del microservicio con Docker Compose.
- Push a la rama main.
- Aprobación manual en el entorno production.

La imagen publicada en GHCR se identifica mediante el SHA
del commit validado y se utiliza para actualizar el
microservicio en Kubernetes.

La aprobación manual y el despliegue en producción
fueron validados exitosamente en la ejecución #69
de GitHub Actions, obteniendo un rollout exitoso
en Kubernetes, con dos réplicas disponibles en
estado Running y sin reinicios.

## 5. Instrumentación y observabilidad (IE1)

Se incorporó Spring Boot Actuator para obtener información
sobre el estado y comportamiento del microservicio,
integrando métricas compatibles con Prometheus.

### Endpoints habilitados

| Endpoint | Función |
|---|---|
| `/actuator/health` | Estado del servicio y sus componentes. |
| `/actuator/info` | Información de la aplicación. |
| `/actuator/metrics` | Consulta de métricas disponibles. |
| `/actuator/prometheus` | Exposición de métricas para Prometheus. |

### Evidencias de funcionamiento

Exposición de métricas de memoria JVM, CPU, hilos,
sesiones y registros de la aplicación.

![Métricas Actuator](docs/evidencias_E3/EV1-actuator-prometheus.png)

Verificación del estado del microservicio, base de datos
H2, espacio en disco y ping, obteniendo estado UP.

![Estado del servicio](docs/evidencias_E3/EV2-actuator-health.png)

---

## 6. Orquestación y despliegue en Kubernetes (IE2)

Se implementó el despliegue del microservicio mediante
k3s en una máquina virtual de Azure.

Los manifiestos se encuentran en la carpeta `k8s/`.

| Archivo | Función |
|---|---|
| `namespace.yaml` | Organización de recursos en streamverse. |
| `configmap.yaml` | Variables de configuración del servicio. |
| `deployment.yaml` | Administración de réplicas y recursos. |
| `service.yaml` | Exposición del microservicio mediante NodePort. |

### Configuración del despliegue

| Parámetro | Valor |
|---|---|
| Namespace | streamverse |
| Réplicas | 2 |
| Puerto del contenedor | 8080 |
| NodePort | 30080 |
| Perfil de Spring Boot | prod |
| Registro de imágenes | GitHub Container Registry |

### Recursos por contenedor

| Recurso | Solicitud | Límite |
|---|---|---|
| CPU | 150m | 500m |
| Memoria | 256Mi | 512Mi |

### Verificación de salud

Se configuraron dos mecanismos de verificación:

- Readiness Probe: determina si el contenedor está
  preparado para recibir solicitudes.
- Liveness Probe: verifica si el contenedor continúa
  funcionando y permite su reinicio ante fallos.

| Parámetro | Readiness | Liveness |
|---|---|---|
| Endpoint | /actuator/health/readiness | /actuator/health/liveness |
| Espera inicial | 20 segundos | 40 segundos |
| Intervalo | 10 segundos | 15 segundos |
| Umbral de fallos | 3 | 3 |

La configuración permite administrar la disponibilidad
del servicio mediante dos réplicas y comprobaciones
periódicas de salud.

---

## 7. Monitoreo con Prometheus y Grafana (IE3)

Se incorporó Prometheus para la recolección de métricas
y Grafana para su visualización.

El archivo `monitoring/prometheus.yml` establece:

- Intervalo de recolección: 15 segundos.
- Intervalo de evaluación: 15 segundos.
- Job: reproduccion-svc.
- Endpoint: /actuator/prometheus.

La configuración versionada utiliza un destino local
mediante host.docker.internal:8080.

El manifiesto de Kubernetes también incorpora anotaciones
para identificar el endpoint de métricas del microservicio.

### Servicios implementados

Según el registro de integración del commit 2b5c0d0,
se utilizaron los siguientes servicios:

| Servicio | Puerto |
|---|---|
| Microservicio | 30080 |
| Prometheus | 30090 |
| Grafana | 30300 |

Para la visualización se utilizó el dashboard JVM
identificado con el número 4701 de Grafana, según
el registro del mismo commit.

### Panel, decisión y acción operacional

| Panel o indicador | Decisión | Acción operacional |
|---|---|---|
| Consumo de CPU | Evaluar saturación del servicio. | Revisar límites de CPU y capacidad de procesamiento. |
| Memoria JVM | Identificar consumo elevado de memoria. | Revisar recursos asignados al contenedor. |
| Estado de salud | Determinar disponibilidad del servicio. | Revisar el estado de los pods y sus probes. |
| Hilos JVM | Identificar posibles problemas de concurrencia. | Revisar registros y comportamiento de la aplicación. |

Las acciones anteriores corresponden a criterios de
respuesta operacional definidos para el monitoreo.
No representan incidentes o intervenciones comprobadas.

---

## 8. Trazabilidad de la implementación

Los cambios de infraestructura, observabilidad y
seguridad quedaron registrados mediante commits y
Pull Requests.

| Pull Request | Implementación |
|---|---|
| #16 | Kubernetes, Azure, Actuator, Prometheus y Grafana. |
| #17 | Sincronización de main con develop. |
| #18 | Auditoría de seguridad e integración de controles CI/CD. |
| #19 | Integración final de develop a main y validación del despliegue mediante la ejecución #69. |

### Resultados de calidad

En el Pull Request #16, SonarQube Cloud registró:

- Quality Gate aprobado.
- 0 nuevos issues.
- 0 Security Hotspots.

Las verificaciones posteriores de seguridad y calidad
se encuentran registradas en GitHub Actions.

### Alcance de las evidencias

Las capturas disponibles en el repositorio permiten
verificar la exposición local de métricas y el estado
de salud del microservicio.

El despliegue en Azure y la puesta en marcha de
Prometheus y Grafana se encuentran registrados en
el commit de integración 2b5c0d0.
---

## 9. Declaración de uso de IA

Durante esta evaluación utilizamos ChatGPT como apoyo
para comprender conceptos, proponer y revisar
configuraciones, resolver errores del pipeline y
organizar la documentación.

Las configuraciones fueron implementadas y verificadas
mediante pruebas y ejecuciones en GitHub Actions.


## 9. Evidencias de la Evaluación Parcial N°3

### Observabilidad y monitoreo (IE1)

- [EV01 - Métricas Actuator y Prometheus](docs/evidencias_E3/EV1-actuator-prometheus.png)
- [EV02 - Estado de salud del microservicio](docs/evidencias_E3/EV2-actuator-health.png)

### Seguridad y cumplimiento (IE5)

- [EV03 - Quality Gate aprobado](docs/evidencias_E3/EV03-quality-gate-sonar.jpg.jpg)
- [EV04 - Ejecución de Gitleaks y Trivy](docs/evidencias_E3/EV04-ejecucion-gitleaks-trivy.jpg.jpg)
- [EV05 - Auditoría de seguridad aprobada](docs/evidencias_E3/EV05-auditoria-aprobada.jpg.jpg)
- [EV12 - Validaciones obligatorias en main](docs/evidencias_E3/EV12-validaciones-obligatorias-main.jpg.jpg)
- [EV17 - Bloqueo de actualización Dependabot](docs/evidencias_E3/EV17-dependabot-merge-bloqueado.jpg.jpg)
- [EV18 - Configuración de protección de main](docs/evidencias_E3/EV18-configuracion-proteccion-main.png.jpeg)
- [EV20 - Pull Request obligatorio](docs/evidencias_E3/EV20-main-pull-request-obligatorio.png.jpeg)

### Validación del pipeline y controles de despliegue (IE6)

- [EV06 - Pipeline inicial exitoso](docs/evidencias_E3/EV06-pipeline-inicial-exitoso.jpg.jpg)
- [EV07 - Prueba de secreto ficticio](docs/evidencias_E3/EV07-prueba-secreto-ficticio.jpg.jpg)
- [EV08 - Detección del secreto mediante Gitleaks](docs/evidencias_E3/EV08-gitleaks-secreto-detectado.jpg.jpg)
- [EV09 - Bloqueo del pipeline](docs/evidencias_E3/EV09-bloqueo-pipeline.jpg.jpg)
- [EV10 - Recuperación del pipeline](docs/evidencias_E3/EV10-recuperacion-pipeline.jpg.jpg)
- [EV11 - Validaciones del PR hacia develop](docs/evidencias_E3/EV11-validaciones-PR-develop.jpg.jpg)
- [EV13 - Espera de aprobación manual](docs/evidencias_E3/EV13-espera-aprobacion-produccion.jpg.jpg)
- [EV14 - Pipeline CI/CD exitoso](docs/evidencias_E3/EV14-pipeline-CD-exitoso.jpg.jpg)
- [EV19 - Configuración del entorno production](docs/evidencias_E3/EV19-configuracion-entorno-production.png.jpeg)

### Despliegue en Kubernetes (IE2)

- [EV15 - Rollout exitoso en Kubernetes](docs/evidencias_E3/EV15-rollout-kubernetes.jpg.jpg)
- [EV16 - Verificación de pods y servicio](docs/evidencias_E3/EV16-verificacion-pods-servicio.jpg.jpg)

---

## 10. Reflexiones individuales

### Reflexión personal - Pamela Albanese - 28/11/2026
Al finalizar esta tercera evaluación, creo que he logrado comprender mucho mejor la importancia de DevOps dentro del desarrollo de software. Si bien en las evaluaciones anteriores me llamó mucho la atención cómo la automatización nos permitía prevenir errores, en esta oportunidad pude llevar ese aprendizaje un poco más allá, incorporando medidas de seguridad y comprobando cómo estas pueden impedir que un cambio llegue a producción.

Una de las cosas que más destaco es que, durante el desarrollo de esta evaluación, nos encontramos con varios errores que tuvimos que ir comprendiendo y solucionando. Si bien esto nos tomó tiempo, considero que fue parte importante del aprendizaje, ya que no se trataba solamente de lograr que el pipeline funcionara, sino también de entender por qué fallaba.

Me quedo con la importancia de no considerar la seguridad como algo que se incorpora al finalizar un proyecto, sino como algo que debe estar presente durante todo su desarrollo. También destaco nuevamente el trabajo en equipo y la coordinación que logramos mantener durante las tres evaluaciones.

### Reflexión personal - Jorge Alvarez - 28-11-2026
Con el cierre de esta tercera evaluación siento que logré aterrizar en un entorno real todo el flujo de despliegue y operación de un microservicio. Haber montado la infraestructura desde cero en Azure con Kubernetes (k3s), configurando los puertos de red, los namespaces y el despliegue continuo desde GitHub Actions, me permitió entender cómo se conectan realmente el desarrollo del código con su puesta en marcha en la nube.

Uno de los aprendizajes más valiosos estuvo en resolver los problemas técnicos que fueron apareciendo en el camino, desde ajustar dependencias y pruebas en el proyecto Java hasta asegurar que el Quality Gate de SonarCloud y los pipelines pasaran sin errores. Más allá de hacer que todo funcionara, ese proceso de depuración me sirvió para comprender cómo mantener la estabilidad y la calidad antes de que un cambio llegue al clúster.

Finalmente, implementar la capa de observabilidad con Prometheus y Grafana me demostró lo clave que es monitorear una aplicación una vez desplegada, ya que permite ver en tiempo real su comportamiento y consumo de recursos. Destaco también la buena coordinación en equipo para dividir los bloques, apoyarnos con las configuraciones del repositorio y sacar adelante toda la evaluación de forma ordenada.


## Estrategia de Ramificación y Flujo de Trabajo Colaborativo

El proyecto implementa un flujo basado en **GitFlow** para garantizar la trazabilidad, la revisión por pares y la estabilidad de los despliegues automatizados:

| Rama | Propósito | Origen | Destino (Merge) |
| :--- | :--- | :--- | :--- |
| `main` | Código estable listo para producción. Protegida contra *push* directo. | `develop` / `hotfix/*` | — |
| `develop` | Rama principal de integración continua y pruebas previas a producción. | `main` | `main` |
| `feature/*` | Desarrollo de nuevas funcionalidades, pipelines o mejoras de documentación. | `develop` | `develop` |
| `hotfix/*` | Correcciones críticas o ajustes urgentes detectados sobre la versión estable. | `main` | `main` y `develop` |

### Políticas de Integración y Calidad
* **Pull Requests obligatorios:** Ningún cambio se integra directamente a `develop` o `main`; todo avance requiere un Pull Request descriptivo revisado y aprobado.
* **Validación automatizada (CI):** Cada Pull Request ejecuta auditoría de seguridad (Gitleaks y Trivy), pruebas unitarias con cobertura JaCoCo, análisis estático en SonarCloud (*Quality Gate*) y verificación de salud del contenedor con Docker Compose.
* **Publicación continua de artefactos:** Al aprobarse los cambios en `develop` o `main`, el pipeline construye y publica automáticamente la imagen Docker versionada en Docker Hub (`j4lvarez/streamverse-api`).

---

# Examen Transversal - Ingeniería DevOps

## 1. Objetivo del Examen Transversal

El Examen Transversal tiene como objetivo consolidar e integrar
las implementaciones realizadas durante las tres evaluaciones
parciales del semestre, incorporando mejoras en la orquestación
de contenedores, observabilidad, seguridad y automatización
del despliegue del microservicio de Reproducción de StreamVerse.

## 2. Arquitectura y entorno de implementación

Para esta etapa se reutilizaron las configuraciones desarrolladas
durante las evaluaciones anteriores, adaptando la infraestructura
a un entorno reproducible mediante Kubernetes y Docker Desktop.

Adicionalmente, se incorporó un clúster temporal de Kubernetes
mediante Kind en GitHub Actions, permitiendo automatizar y
validar el despliegue sin depender de una máquina virtual
permanente en Azure.

### Tecnologías utilizadas

| Tecnología | Propósito |
|---|---|
| Java 21 y Spring Boot | Desarrollo del microservicio |
| Docker | Contenerización de la aplicación |
| Docker Hub | Registro de imágenes |
| Kubernetes | Orquestación de contenedores |
| Kind | Creación de clústeres Kubernetes |
| Docker Desktop | Infraestructura local |
| GitHub Actions | Automatización CI/CD |
| Spring Boot Actuator | Exposición de métricas y estado de salud |
| Prometheus | Recolección de métricas |
| Grafana | Visualización de indicadores |
| Istio | Gestión y seguridad de comunicaciones |
| Gitleaks | Detección de secretos |
| Trivy | Detección de vulnerabilidades |
| JaCoCo | Cobertura de pruebas |
| SonarQube Cloud | Análisis de calidad del código |

### Entornos de ejecución

| Entorno | Propósito |
|---|---|
| Kubernetes local | Implementación y pruebas de infraestructura y observabilidad |
| GitHub Actions con Kind | Validación automatizada del despliegue |
| Docker Hub | Almacenamiento y distribución de imágenes |

El clúster generado mediante GitHub Actions es temporal y se
utiliza para validar la implementación. No corresponde a un
entorno permanente de producción.

## 3. Orquestación de contenedores con Kubernetes

Se implementó el despliegue del microservicio en Kubernetes
mediante Docker Desktop y Kind, reutilizando y adaptando
los manifiestos de las evaluaciones anteriores.

### Manifiestos implementados

| Archivo | Función |
|---|---|
| `k8s/namespace.yaml` | Organización y aislamiento de recursos |
| `k8s/configmap.yaml` | Configuración del microservicio |
| `k8s/deployment.yaml` | Administración de réplicas y recursos |
| `k8s/service.yaml` | Exposición del microservicio mediante NodePort |

### Configuración del despliegue

| Parámetro | Valor |
|---|---|
| Namespace | streamverse |
| Réplicas | 2 |
| Puerto del contenedor | 8080 |
| NodePort | 30080 |
| Registro de imágenes | Docker Hub |
| Imagen | j4lvarez/streamverse-api |
| CPU solicitada | 150m |
| Límite de CPU | 500m |
| Memoria solicitada | 256Mi |
| Límite de memoria | 512Mi |

Se mantuvieron las configuraciones de Readiness Probe y
Liveness Probe para verificar la disponibilidad y el estado
de salud de los contenedores.

### Pruebas de funcionamiento

| Prueba | Resultado |
|---|---|
| Despliegue de dos réplicas | Exitoso |
| Verificación del endpoint de salud | Estado UP |
| Escalamiento manual de dos a tres réplicas | Exitoso |
| Eliminación de un pod | Recuperación automática |
| Restablecimiento a dos réplicas | Exitoso |
| Consulta de logs | Exitosa |
| Exposición de métricas Actuator | Exitosa |

Estas pruebas permitieron comprobar la capacidad de
Kubernetes para administrar réplicas, escalar el servicio
y recuperar automáticamente los pods eliminados.

### Verificación mediante comandos

```bash
kubectl get nodes
kubectl get pods -n streamverse
kubectl get deployments -n streamverse
kubectl get svc -n streamverse
kubectl logs -n streamverse -l app=reproduccion-svc
```

Para acceder localmente al microservicio se utilizó:

```bash
kubectl port-forward svc/reproduccion-svc 8080:80 -n streamverse
```

Se utilizó port-forward debido a que el acceso directo
mediante NodePort no respondió en el entorno local.

---

## 4. Observabilidad con Prometheus y Grafana

Se implementó una infraestructura de monitoreo dentro
del clúster de Kubernetes, utilizando un namespace
independiente denominado `monitoring`.

A diferencia de la evaluación anterior, Prometheus
utiliza descubrimiento automático de pods, evitando
depender de direcciones IP configuradas manualmente.

### Arquitectura de monitoreo

```mermaid
flowchart LR
    A[Replica 1 StreamVerse] -->|Actuator| C[Prometheus]
    B[Replica 2 StreamVerse] -->|Actuator| C
    C --> D[Grafana]
    D --> E[Dashboard operacional]
```

### Configuración de Prometheus

- Intervalo de recolección de métricas: 15 segundos.
- Intervalo de evaluación: 15 segundos.
- Descubrimiento automático mediante Kubernetes.
- Recolección de métricas desde /actuator/prometheus.
- Identificación individual de cada réplica.
- Permisos de descubrimiento mediante RBAC.
- Retención configurada de métricas: 7 días.

Los manifiestos se encuentran versionados en
`monitoring/k8s/`.

### Dashboard de Grafana

Se implementó un dashboard personalizado y versionado
en el repositorio, con conexión automática a Prometheus.

| Indicador | Propósito |
|---|---|
| Réplicas disponibles | Verificar disponibilidad del servicio |
| Disponibilidad por réplica | Identificar instancias no disponibles |
| Uso de CPU del proceso | Detectar posibles problemas de rendimiento |
| Memoria JVM utilizada | Evaluar el consumo de memoria |
| Solicitudes HTTP por segundo | Monitorear la actividad del servicio |
| Errores HTTP 5xx por segundo | Detectar errores internos |

### Decisiones operacionales

| Indicador | Acción ante una anomalía |
|---|---|
| Disminución de réplicas disponibles | Revisar pods, eventos y probes |
| CPU elevada de forma sostenida | Evaluar recursos y escalamiento |
| Consumo elevado de memoria | Revisar configuración JVM y límites |
| Aumento de solicitudes HTTP | Evaluar capacidad del servicio |
| Incremento de errores 5xx | Revisar logs y funcionamiento de la aplicación |

### Resultados verificados

- Prometheus detectó automáticamente las dos réplicas.
- Ambas instancias presentaron estado UP.
- Grafana mostró métricas de las dos instancias.
- Se visualizaron variaciones de CPU y memoria.
- Se registraron solicitudes HTTP.
- No se observaron errores HTTP 5xx durante el período
  de monitoreo verificado.

### Acceso a las herramientas

Prometheus:

```bash
kubectl port-forward svc/prometheus 9091:9090 -n monitoring
```

Grafana:

```bash
kubectl port-forward svc/grafana 3000:3000 -n monitoring
```

La configuración de monitoreo se encuentra versionada
para facilitar su reproducción en otros entornos.

El almacenamiento de Prometheus es temporal, por lo que
no se garantiza la conservación del historial de métricas
ante la eliminación o recreación de su pod.

---

## 5. Gestión de secretos en Kubernetes

Se implementó la gestión de credenciales de Grafana
mediante Kubernetes Secret, evitando incorporar usuarios
y contraseñas directamente en los manifiestos versionados.

### Medidas de seguridad implementadas

- Separación de credenciales y configuración.
- Utilización de Kubernetes Secret.
- Inyección de credenciales mediante variables de entorno.
- Exclusión de credenciales reales del repositorio GitHub.
- Separación de los recursos de monitoreo mediante namespace.
- Control de permisos de Prometheus mediante RBAC.

Las credenciales deben configurarse en cada entorno
antes de realizar el despliegue de Grafana.

Kubernetes Secret permite separar la información sensible
de los manifiestos, pero no garantiza por sí solo el
cifrado de los datos almacenados en etcd.

---

## 6. Service Mesh mediante Istio

Se incorporó Istio como capa de gestión y seguridad
de las comunicaciones entre servicios dentro del clúster
de Kubernetes.

### Configuración implementada

| Componente | Configuración |
|---|---|
| Versión de Istio | 1.32.1 |
| Namespace de Istio | istio-system |
| Namespace de aplicación | streamverse |
| Inyección automática | Habilitada |
| Proxy de comunicaciones | Envoy |
| Seguridad de comunicaciones | mTLS |
| Política de autenticación | PERMISSIVE |
| Balanceo de carga | ROUND_ROBIN |

### Manifiestos versionados

| Archivo | Propósito |
|---|---|
| `k8s/namespace.yaml` | Habilitar la inyección automática de Istio |
| `k8s/istio/peer-authentication.yaml` | Configurar la política de autenticación |
| `k8s/istio/destination-rule.yaml` | Configurar cifrado y balanceo de tráfico |

### Arquitectura de comunicaciones

```mermaid
flowchart LR
    A[Cliente dentro de la malla] --> B[Proxy Envoy cliente]
    B -->|mTLS| C[Proxy Envoy replica 1]
    B -->|mTLS| D[Proxy Envoy replica 2]
    C --> E[Microservicio replica 1]
    D --> F[Microservicio replica 2]
```

### Validación de Istio

Se verificó la instalación y el funcionamiento de los
proxies Envoy mediante los siguientes comandos:

```bash
istioctl version
istioctl proxy-status
istioctl analyze -n streamverse
kubectl get pods -n streamverse
kubectl get destinationrule,peerauthentication -n streamverse
```

Los resultados permitieron comprobar:

- Dos pods en estado Running con disponibilidad 2/2.
- Proxies Envoy registrados en el plano de control.
- Ausencia de problemas de validación en Istio.
- Comunicación exitosa entre servicios.
- Continuidad del monitoreo mediante Prometheus y Grafana.

### Validación de mTLS y balanceo de carga

Se creó temporalmente un pod de prueba denominado
`istio-test`, desde el cual se realizaron solicitudes
HTTP al microservicio de Reproducción.

Mediante las métricas internas de Envoy se verificó
la distribución de solicitudes entre ambas réplicas.

| Indicador | Resultado |
|---|---|
| Solicitudes realizadas | 21 |
| Solicitudes recibidas por la primera réplica | 11 |
| Solicitudes recibidas por la segunda réplica | 10 |
| Código de respuesta HTTP | 200 |
| Política de seguridad observada | mutual_tls |

La distribución obtenida es consistente con la estrategia
de balanceo ROUND_ROBIN configurada.

La métrica `connection_security_policy="mutual_tls"`
permitió comprobar que las solicitudes observadas
utilizaron comunicaciones cifradas mediante mTLS.

Se mantuvo la política PERMISSIVE para permitir la
compatibilidad con las herramientas de monitoreo.
Esta configuración admite conexiones cifradas y no
cifradas, por lo que no exige mTLS para todo el tráfico.

Una vez finalizadas las pruebas, se eliminó el pod
temporal `istio-test`, manteniendo operativas las
dos réplicas del microservicio.

### Resultados

La incorporación de Istio permitió implementar y
validar una capa adicional de seguridad, distribución
de tráfico y observabilidad de las comunicaciones,
sin modificar el código fuente del microservicio.

---

## 7. Integración con AWS CloudWatch

Se implementó la integración entre el clúster local de
Kubernetes y AWS CloudWatch, utilizando AWS CLI y las
credenciales temporales proporcionadas por AWS Academy.

El objetivo de esta integración es disponer de indicadores
de disponibilidad del microservicio en una plataforma
de monitoreo externa al clúster.

### Configuración implementada

| Parámetro | Configuración |
|---|---|
| Plataforma | AWS CloudWatch |
| Región | us-east-1 |
| Namespace | StreamVerse/Kubernetes |
| Herramienta de conexión | AWS CLI |
| Automatización | PowerShell |
| Intervalo de publicación | 60 segundos |
| Autenticación | Credenciales temporales de AWS Academy |

### Métricas implementadas

| Métrica | Descripción | Valor observado |
|---|---|---|
| AvailableReplicas | Réplicas disponibles | 2 |
| DesiredReplicas | Réplicas deseadas | 2 |
| UnavailableReplicas | Réplicas no disponibles | 0 |

### Automatización de métricas

Se desarrolló el script:

`monitoring/cloudwatch/publish-metrics.ps1`

Este script consulta directamente el estado del Deployment
mediante kubectl, procesa los resultados y publica las
métricas correspondientes en AWS CloudWatch.

### Flujo de integración

```mermaid
flowchart LR
    A[Kubernetes] --> B[Consulta mediante kubectl]
    B --> C[Script PowerShell]
    C --> D[AWS CLI]
    D --> E[AWS CloudWatch]
    E --> F[Visualizacion de metricas]
```

### Ejecución del script

Una vez configuradas las credenciales de AWS y verificada
la conexión con Kubernetes, se puede ejecutar:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\monitoring\cloudwatch\publish-metrics.ps1 -IntervalSeconds 60 -Iterations 5
```

El script incorpora validaciones para detectar errores
al consultar Kubernetes o publicar información en AWS.

### Resultados obtenidos

- Autenticación exitosa mediante AWS Academy.
- Publicación de métricas reales del clúster local.
- Creación del namespace personalizado en CloudWatch.
- Visualización de las tres métricas implementadas.
- Validación del envío periódico de información.
- Versionamiento del script en GitHub.

### Seguridad y limitaciones

Las credenciales de AWS no se incorporan al código
fuente ni a los archivos versionados.

La publicación de métricas depende de la vigencia de
las credenciales temporales y de la ejecución del script.

No se implementó un agente permanente de CloudWatch.
Se utilizó un mecanismo de publicación periódica para
controlar el consumo de recursos y presupuesto académico.

---

## 8. Pipeline CI/CD del Examen Transversal

Se reutilizó el pipeline de integración continua
desarrollado durante las evaluaciones anteriores,
incorporando la publicación de imágenes en Docker Hub
y adaptando el despliegue continuo a Kubernetes.

### Archivos de automatización

| Archivo | Responsabilidad |
|---|---|
| `.github/workflows/ci.yml` | Integración continua, seguridad, pruebas y publicación |
| `.github/workflows/cd-k8s.yml` | Despliegue y validación en Kubernetes |
| `audit/security-audit.sh` | Auditoría automatizada de seguridad |
| `Dockerfile` | Construcción de la imagen del microservicio |
| `docker-compose.yml` | Orquestación y validación previa del contenedor |

### Integración continua (CI)

El pipeline contempla las siguientes etapas:

1. Auditoría de seguridad mediante Gitleaks y Trivy.
2. Configuración del entorno Java 21.
3. Compilación y ejecución de pruebas automatizadas.
4. Verificación de cobertura mediante JaCoCo.
5. Análisis de calidad mediante SonarQube Cloud,
   según las condiciones configuradas.
6. Construcción de la imagen Docker.
7. Despliegue de prueba mediante Docker Compose.
8. Verificación del estado saludable del microservicio.
9. Publicación de la imagen en Docker Hub para los
   eventos push configurados.

### Despliegue continuo (CD)

Se modificó el workflow `cd-k8s.yml` para eliminar
la dependencia de la infraestructura anterior en Azure
y la publicación duplicada de imágenes en GHCR.

La nueva implementación utiliza un runner de GitHub
Actions con un clúster temporal de Kubernetes
mediante Kind.

### Etapas del despliegue

1. Descarga del código fuente.
2. Creación del clúster Kubernetes.
3. Instalación de Istio.
4. Aplicación de los manifiestos de Kubernetes.
5. Aplicación de las políticas de Istio.
6. Verificación del rollout del Deployment.
7. Validación de la configuración de Istio.
8. Verificación de los recursos desplegados.
9. Comprobación del endpoint de salud.
10. Generación de diagnósticos en caso de fallos.

### Flujo integrado CI/CD

```mermaid
flowchart TD
    A[Push o Pull Request] --> B[Gitleaks y Trivy]
    B --> C{Auditoria aprobada?}
    C -->|No| X[Pipeline detenido]
    C -->|Si| D[Pruebas y JaCoCo]
    D --> E{Pruebas aprobadas?}
    E -->|No| X
    E -->|Si| F[SonarQube cuando corresponde]
    F --> G{Controles aprobados?}
    G -->|No| X
    G -->|Si| H[Construccion Docker]
    H --> I[Docker Compose y Healthcheck]
    I --> J{Servicio saludable?}
    J -->|No| X
    J -->|Si| K{Evento push?}
    K -->|No| Y[Validacion CI completada]
    K -->|Si| L[Publicacion Docker Hub]
    L --> M{Rama main?}
    M -->|No| Y
    M -->|Si| N[Creacion cluster Kind]
    N --> O[Instalacion Istio]
    O --> P[Despliegue Kubernetes]
    P --> Q[Verificacion rollout y salud]
    Q --> R[Validacion CD completada]
```

### Trazabilidad de imágenes

Las imágenes publicadas en Docker Hub utilizan las
siguientes etiquetas:

- SHA del commit: permite identificar una versión
  específica del código fuente.
- latest: permite utilizar la imagen publicada más
  recientemente con dicha etiqueta.

Durante la validación independiente del CD en la rama
feature/k8s-monitoring se utilizó la imagen pública
latest.

Para la ejecución integrada desde main, el workflow
está configurado para utilizar la imagen identificada
mediante el SHA del commit.

### Resultados de validación del CD

| Etapa | Resultado |
|---|---|
| Creación del clúster Kind | Aprobada |
| Instalación de Istio | Aprobada |
| Despliegue del microservicio | Aprobada |
| Validación de Istio | Aprobada |
| Verificación de recursos | Aprobada |
| Health Check | Aprobada |
| Diagnósticos de fallos | Omitidos al no existir fallos |

La ejecución independiente del pipeline CD fue
validada exitosamente en el fork de Pamela Albanese.

- Rama: feature/k8s-monitoring.
- Commit: adb768d.
- Duración del workflow: 1 minuto y 59 segundos.
- Resultado: exitoso.

### Alcance y limitaciones

El pipeline permite validar automáticamente el
despliegue en un clúster temporal de Kubernetes.

No corresponde a un despliegue permanente en
producción ni actualiza el clúster local de Docker Desktop.

Prometheus, Grafana y la integración con CloudWatch
fueron implementados y validados de manera independiente
en el entorno local.

La ejecución independiente del CD no sustituye los
controles de seguridad y calidad del pipeline CI.

La validación completa del flujo integrado CI/CD en
el repositorio original queda pendiente de la
integración mediante Pull Request.

---

## 9. Seguridad, calidad y cumplimiento

Durante el Examen Transversal se conservaron los
controles de seguridad y calidad implementados durante
las evaluaciones anteriores, incorporando nuevas
medidas a nivel de infraestructura y comunicaciones.

### Controles implementados

| Control | Herramienta | Propósito |
|---|---|---|
| Detección de secretos | Gitleaks | Prevenir la exposición de credenciales |
| Análisis de vulnerabilidades | Trivy | Detectar vulnerabilidades críticas |
| Pruebas automatizadas | JUnit | Verificar el funcionamiento del código |
| Cobertura de pruebas | JaCoCo | Controlar la cobertura del código |
| Calidad del código | SonarQube Cloud | Verificar el cumplimiento del Quality Gate |
| Validación del contenedor | Docker Healthcheck | Comprobar el funcionamiento del servicio |
| Gestión de credenciales | Kubernetes Secret | Separar información sensible |
| Control de permisos | RBAC | Limitar el acceso a recursos de Kubernetes |
| Seguridad de comunicaciones | Istio y mTLS | Cifrar comunicaciones dentro de la malla |
| Disponibilidad | Kubernetes Probes | Detectar problemas de funcionamiento |
| Monitoreo | Prometheus, Grafana y CloudWatch | Detectar anomalías operacionales |

### Controles previos al despliegue

El pipeline integrado establece dependencias entre
las etapas de auditoría, compilación, pruebas y
despliegue.

Si una etapa obligatoria falla, las etapas que
dependen de ella no deben ejecutarse.

La validación mediante Docker Compose y Healthcheck
permite comprobar el funcionamiento del microservicio
antes de publicar la imagen y ejecutar el despliegue
en Kubernetes.

Estas verificaciones constituyen pruebas de aceptación
técnica del servicio, pero no reemplazan una suite
completa de pruebas de aceptación funcional.

### Políticas de revisión y aprobación

Se mantiene la estrategia GitFlow y la integración
mediante Pull Requests como mecanismo de revisión
y trazabilidad de los cambios.

La configuración efectiva de las reglas de protección
y aprobación debe verificarse en el repositorio original.

El nuevo workflow CD no incorpora actualmente una
aprobación manual mediante GitHub Environments.

### Limitaciones y oportunidades de mejora

- Implementar almacenamiento persistente para las
  herramientas de monitoreo.
- Incorporar una plataforma centralizada de logs.
- Automatizar el despliegue de toda la infraestructura
  de observabilidad desde GitHub Actions.
- Implementar una publicación permanente de métricas
  hacia AWS CloudWatch.
- Evaluar la aplicación de una política mTLS STRICT.
- Incorporar pruebas de aceptación funcional adicionales.
- Restablecer la aprobación manual para despliegues
  en un futuro entorno permanente de producción.

---

## 10. Trazabilidad y trabajo colaborativo

Durante el Examen Transversal se mantuvo la estrategia
de trabajo colaborativo basada en GitFlow.

Las implementaciones se desarrollaron en ramas
independientes, utilizando commits descriptivos para
facilitar la revisión y trazabilidad de los cambios.

### Distribución de responsabilidades

| Integrante | Responsabilidades |
|---|---|
| Jorge Alvarez | GitFlow, integración continua, pruebas, seguridad, calidad del código y publicación de imágenes en Docker Hub |
| Pamela Albanese | Kubernetes, observabilidad, gestión de secretos, Istio, mTLS, AWS CloudWatch, adaptación del CD y documentación de estas implementaciones |

### Registro de implementaciones

| Commit | Implementación |
|---|---|
| `5b7e001` | Adaptación de la imagen Docker Hub en Kubernetes |
| `cc6263c` | Implementación de Prometheus en Kubernetes |
| `e8f468f` | Implementación de Grafana, dashboard y gestión de secretos |
| `75d71bb` | Implementación de Istio, mTLS y balanceo de carga |
| `992f1ee` | Automatización de métricas hacia AWS CloudWatch |
| `adb768d` | Activación y validación del pipeline CD en GitHub Actions |

### Gestión de permisos y continuidad del trabajo

Debido a las limitaciones de permisos de escritura
en el repositorio original, se utilizó un fork para
continuar con el desarrollo y versionamiento de las
implementaciones correspondientes a Kubernetes
y observabilidad.

Repositorio original:

https://github.com/Jalvarezza/Examen-DevOps-StreamVerse

Fork utilizado:

https://github.com/PamelaAlbaneseZu/Examen-DevOps-StreamVerse

Rama de trabajo:

`feature/k8s-monitoring`

Esta estrategia permitió continuar con el desarrollo,
respaldar los cambios y validar el pipeline CD sin
modificar directamente las ramas principales del
repositorio original.

La integración definitiva se realizará mediante
Pull Request y revisión por parte del equipo.

### Evidencias verificables

Las implementaciones pueden verificarse mediante:

- Historial de commits.
- Manifiestos de Kubernetes.
- Configuraciones de Prometheus y Grafana.
- Dashboard versionado.
- Manifiestos de Istio.
- Script de integración con AWS CloudWatch.
- Archivos de GitHub Actions.
- Registros de ejecución de los pipelines.
- Demostración del funcionamiento de la infraestructura.

---

## 11. Declaración de uso de inteligencia artificial

Durante el desarrollo del Examen Transversal se utilizó
ChatGPT como herramienta de apoyo para comprender
conceptos, generar y revisar configuraciones, interpretar
errores, proponer soluciones técnicas y organizar
la documentación del proyecto.

Las configuraciones propuestas fueron ejecutadas,
revisadas y validadas mediante pruebas en los
entornos correspondientes.

El uso de inteligencia artificial permitió complementar
el aprendizaje y apoyar la resolución de problemas
durante la implementación, manteniendo la responsabilidad
de los integrantes sobre las decisiones técnicas,
los resultados obtenidos y la comprensión de las
soluciones presentadas.

---

## 12. Reflexiones individuales

### Reflexión personal - Pamela Albanese - 12/12/2026

Al finalizar este Examen Transversal, considero que
he logrado comprender mucho mejor cómo se relacionan
las distintas herramientas que fuimos utilizando
durante el semestre.

En esta oportunidad tuve que enfrentarme de manera
más independiente a la implementación de Kubernetes,
Prometheus, Grafana, Istio y AWS CloudWatch, lo que
me permitió entender conceptos que anteriormente
conocía principalmente desde la teoría.

Una de las cosas que más destaco es que, durante
el desarrollo, surgieron varios problemas relacionados
con permisos, configuraciones, credenciales y
comunicación entre herramientas. Si bien resolverlos
requirió bastante tiempo, considero que fueron parte
importante del aprendizaje.

También pude comprender que no siempre es necesario
comenzar nuevamente desde cero cuando una solución
presenta dificultades, sino que es posible reutilizar
lo que ya tenemos, adaptar las configuraciones y
buscar alternativas que nos permitan continuar.

Me quedo con la importancia de la automatización,
la seguridad y el monitoreo dentro del desarrollo
de software, entendiendo que no basta con que una
aplicación funcione, sino que también debemos ser
capaces de desplegarla, observar su comportamiento
y responder ante posibles fallos.

Finalmente, considero que esta asignatura me permitió
adquirir conocimientos prácticos que complementan
mi formación como Ingeniera en Informática y que
espero seguir fortaleciendo durante mi desarrollo
profesional.

### Reflexión personal - Jorge Alvarez - 12/12/2026