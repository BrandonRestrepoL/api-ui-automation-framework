# 🚀 Petstore & SauceDemo Automation Framework

Este proyecto es un ecosistema de automatización híbrido que combina **Karate DSL** para pruebas de API de alto rendimiento y **Serenity BDD con Screenplay** para pruebas de interfaz web (UI).

---

## 🛠️ Tecnologías Principales
* **Java 17+**
* **Karate DSL**: Pruebas de API y validación de esquemas.
* **Serenity BDD**: Framework de pruebas UI con reportes detallados.
* **Screenplay Pattern**: Patrón de diseño orientado a actores, tareas y objetivos.
* **Maven**: Gestión de dependencias y ejecución de ciclos de vida.

---

## 📂 Estructura del Proyecto

```text
src/test/java/
├── api/                       # Módulo de API (Karate)
│   ├── data/                  # Archivos JSON de prueba (pet-data.json)
│   ├── features/              # Escenarios BDD (.feature)
│   ├── helpers/               # Funciones reutilizables (pet-helper.feature)
│   └── runners/               # Runner de JUnit para Karate (PetstoreRunner)
├── web/                       # Módulo de UI (Serenity Screenplay)
│   ├── tasks/                 # Acciones de alto nivel (Login, AddProduct...)
│   ├── questions/             # Validaciones y aserciones (OrderConfirmationMessage)
│   ├── ui/                    # Locators y Page Objects
│   └── runners/               # Runner de JUnit para Serenity (SauceDemoRunner)

```

## 🏃 Cómo ejecutar las pruebas
### 1. Ejecución de API (Karate)

Para ejecutar todas las pruebas de la API de Petstore:

```bash
mvn test -Dtest=PetstoreRunner
```

**Ejecución por Tags:**

Para ejecutar solo escenarios con una etiqueta específica:

```bash
mvn test -Dtest=PetstoreRunner "-Dkarate.options=--tags @regression"
```

### 2. Ejecución Web (Serenity)
Para ejecutar el flujo E2E en la web de SauceDemo:

```bash
mvn test -Dtest=SauceDemoRunner
```

## 📊 Reportabilidad
El framework genera reportes independientes para cada tipo de prueba:

* **Reporte de Karate (API):** Después de la ejecución, el reporte se encuentra en:

    ```target/karate-reports/karate-summary.html``` 

    Enfocado en Request/Response y detalles del protocolo HTTP.

* **Serenity (Negocio):** Para generar el reporte visual de Serenity, ejecuta:

    ```bash 
    mvn serenity:aggregate
    ```
    Luego ábrelo en: ```target/site/serenity/index.html```

    Enfocado en pasos narrativos y evidencia visual (screenshots).


## ✨ Características Destacadas

* **Data-Driven Testing:** Uso de archivos JSON externos para la gestión de datos.

* **Idempotencia:** Generación de IDs dinámicos para evitar colisiones en la base de datos de la API.

* **Separación de Responsabilidades:** Arquitectura limpia que separa la lógica de negocio de la implementación técnica (API/UI).

## 🔧 Configuración Requerida
1. Clonar el repositorio.

2. Asegurarse de tener instalado **Maven** y **JDK 17**.

3. Si usas **VS Code**, se recomienda instalar el "Extension Pack for Java" y limpiar el workspace (```Java: Clean Java Language Server Workspace```) para asegurar la correcta indexación de rutas.