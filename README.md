# Automatización de Pruebas API Weather (Open-Meteo) con Karate DSL

Este proyecto contiene pruebas automatizadas para las APIs de Open-Meteo (Geocoding y Forecast), implementadas utilizando **Karate DSL** y **Java**.

El proyecto sigue buenas prácticas de automatización como **Page Object Model (POM)** (separación de servicios y tests), **BDD** (Behavior Driven Development) y ejecución paralela.

## 📋 Prerrequisitos

Para ejecutar este proyecto necesitas tener instalado:

1.  **Java JDK**: Versión 8 o superior (Se recomienda JDK 11 o 17).
    *   Verificar con: `java -version`
2.  **Maven**: Herramienta de gestión de dependencias y construcción.
    *   Verificar con: `mvn -version`
3.  **Git**: Para clonar el repositorio.

## 🚀 Instalación

1.  **Clonar el repositorio**:
    ```bash
    git clone <url-del-repositorio>
    cd demo-api-automation
    ```

2.  **Descargar dependencias**:
    Ejecuta el siguiente comando para descargar las librerías necesarias (Karate, JUnit, etc.):
    ```bash
    mvn clean compile
    ```

## 📂 Estructura del Proyecto

El proyecto está organizado de la siguiente manera en `src/test/java`:

*   **`services/`**: Contiene los archivos `.feature` reutilizables que actúan como capas de servicio (API calls).
    *   `geocoding.feature`: Servicio de búsqueda de ciudades.
    *   `forecast.feature`: Servicio de pronóstico del clima.
*   **`tests/`**: Contiene los escenarios de prueba funcionales y E2E.
    *   `GeocodingTests.feature`: Pruebas de la API de geolocalización (casos felices, negativos, bordes).
    *   `ForecastTests.feature`: Pruebas de la API de pronóstico.
    *   `WeatherE2E.feature`: Flujo completo (Buscar ciudad -> Obtener coordenadas -> Consultar clima).
*   **`karate-config.js`**: Archivo de configuración global donde se definen las URLs base y variables de entorno.
*   **`weather/TestParallel.java`**: Runner de JUnit 5 configurado para ejecución paralela.

## ▶️ Ejecución de Pruebas

### Ejecutar todas las pruebas
Para correr todos los escenarios de prueba en paralelo:

```bash
mvn test
```

### Ejecutar pruebas específicas por Tags
El proyecto utiliza tags para clasificar las pruebas (ej: `@smoke`, `@e2e`, `@negative`, `@happy_path`).

Para ejecutar solo un grupo específico (Nota: esto depende de cómo se pasen los argumentos al runner, por defecto `mvn test` ejecuta todo lo definido en `TestParallel.java`).

Ejemplos de ejecución filtrando por tags:

- Solo escenarios de “smoke”:
  ```bash
  mvn test -Dkarate.options="--tags @smoke"
  ```

- Solo escenarios que muestran el clima consultado en los logs:
  ```bash
  mvn test -Dkarate.options="--tags @show_weather"
  ```

- Solo escenarios de calidad de datos de clima (rangos razonables de temperatura y viento):
  ```bash
  mvn test -Dkarate.options="--tags @data_quality"
  ```

- Solo escenarios de casos borde (inputs extremos, límites de coordenadas, formatos raros de texto):
  ```bash
  mvn test -Dkarate.options="--tags @edge_case"
  ```

## 📊 Reportes de Pruebas

Una vez finalizada la ejecución, el proyecto genera dos tipos de reportes:

### 1. Reporte Nativo de Karate
Es un reporte técnico detallado paso a paso con logs de requests y responses.
*   **Ubicación**: `target/karate-reports/karate-summary.html`

### 2. Reporte Avanzado de Cucumber (Nuevo) 🌟
Este reporte proporciona una vista gerencial y estadística mucho más amigable, con gráficos de torta, duración de tests y desglose por tags.
*   **Ubicación**: `target/cucumber-html-reports/overview-features.html`

**Cómo leer el reporte avanzado:**
1.  Abre el archivo `overview-features.html` en tu navegador.
2.  Verás un dashboard con el estado general (Passed/Failed).
3.  Puedes navegar por las pestañas "Tags", "Steps" y "Failures" para análisis detallado.
4.  Si hay fallos, el reporte muestra exactamente en qué paso ocurrió el error junto con la excepción.

## 🛠️ Tecnologías Utilizadas

*   **Karate DSL 1.4.1**: Framework de pruebas.
*   **Java 8+**: Lenguaje base.
*   **Maven**: Gestión de proyecto.
*   **JUnit 5**: Motor de ejecución.

*Creado por Anderson Duque*
