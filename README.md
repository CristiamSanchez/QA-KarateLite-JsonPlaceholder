# Proyecto de Pruebas - JSONPlaceholder API con Karate

Este proyecto contiene pruebas automatizadas para la API de JSONPlaceholder utilizando el framework Karate.

## 📋 Requisitos Previos

- Java JDK 11 o superior
- Maven 3.6 o superior
- IDE (IntelliJ IDEA, Eclipse, VS Code, etc.)

## 🏗️ Estructura del Proyecto

```
Pruebas-JsonPlaceholder/
├── src/
│   └── test/
│       ├── java/
│       │   └── karate/
│       │       └── TestRunner.java          # Runner principal de JUnit
│       └── resources/
│           ├── karate-config.js             # Configuración global de Karate
│           └── features/                     # Carpeta de features/tests
│               ├── posts/
│               │   └── posts.feature        # Tests para endpoint /posts
│               ├── albums/
│               │   └── albums.feature       # Tests para endpoint /albums
│               └── users/
│                   └── users.feature        # Tests para endpoint /users
├── pom.xml                                   # Configuración Maven
└── README.md
```

## 🚀 Endpoints Probados

La API base es: `https://jsonplaceholder.typicode.com`

### Posts (`/posts`)
- GET - Obtener todos los posts
- GET - Obtener un post por ID
- POST - Crear un nuevo post
- PUT - Actualizar un post
- PATCH - Actualizar parcialmente un post
- DELETE - Eliminar un post

### Albums (`/albums`)
- GET - Obtener todos los álbumes
- GET - Obtener un álbum por ID
- GET - Filtrar álbumes por usuario
- POST - Crear un nuevo álbum
- PUT - Actualizar un álbum
- PATCH - Actualizar parcialmente un álbum
- DELETE - Eliminar un álbum

### Users (`/users`)
- GET - Obtener todos los usuarios
- GET - Obtener un usuario por ID
- GET - Filtrar usuarios por username
- POST - Crear un nuevo usuario
- PUT - Actualizar un usuario
- PATCH - Actualizar parcialmente un usuario
- DELETE - Eliminar un usuario

## 📦 Instalación

1. Clonar o descargar el proyecto
2. Abrir una terminal en la carpeta del proyecto
3. Ejecutar el siguiente comando para descargar las dependencias:

```bash
mvn clean install -DskipTests
```

## ▶️ Ejecución de Pruebas

### Ejecutar todas las pruebas:
```bash
mvn test
```

### Ejecutar pruebas específicas por endpoint:

**Solo Posts:**
```bash
mvn test -Dtest=TestRunner#testPosts
```

**Solo Albums:**
```bash
mvn test -Dtest=TestRunner#testAlbums
```

**Solo Users:**
```bash
mvn test -Dtest=TestRunner#testUsers
```

### Ejecutar con diferentes entornos:
```bash
mvn test -Dkarate.env=dev
mvn test -Dkarate.env=qa
mvn test -Dkarate.env=prod
```

## 📊 Reportes

Después de ejecutar las pruebas, Karate genera varios reportes HTML automáticamente.

### Ver reportes con el script:
```powershell
.\view-reports.ps1
```

Este script te permite seleccionar qué reporte ver:
- **Reporte General**: Vista consolidada de todas las pruebas
- **Posts Endpoint**: Resultados específicos de /posts
- **Albums Endpoint**: Resultados específicos de /albums
- **Users Endpoint**: Resultados específicos de /users
- **Timeline**: Cronología de ejecución
- **Tags**: Pruebas agrupadas por tags

### Rutas de los reportes:
```
target/karate-reports/karate-summary.html         (Reporte general)
target/karate-reports/features.posts.posts.html   (Endpoint Posts)
target/karate-reports/features.albums.albums.html (Endpoint Albums)
target/karate-reports/features.users.users.html   (Endpoint Users)
target/karate-reports/karate-timeline.html        (Timeline)
target/karate-reports/karate-tags.html            (Tags)
```

## 🛠️ Configuración

El archivo `karate-config.js` contiene la configuración global:
- URL base de la API
- Timeouts de conexión
- Configuraciones por entorno (dev, qa, prod)

## 📝 Escribir Nuevas Pruebas

Para agregar nuevos tests:

1. Crear un nuevo archivo `.feature` en la carpeta correspondiente
2. Usar sintaxis Gherkin con keywords de Karate
3. Ejecutar las pruebas

Ejemplo básico:
```gherkin
Feature: Nombre del feature

  Background:
    * url baseUrl
    * def myPath = '/endpoint'

  Scenario: Descripción del escenario
    Given path myPath
    When method GET
    Then status 200
    And match response == '#array'
```

## 🔗 Recursos

- [Documentación de Karate](https://github.com/karatelabs/karate)
- [JSONPlaceholder API](https://jsonplaceholder.typicode.com/)
- [Karate Demo](https://github.com/karatelabs/karate/tree/master/karate-demo)

## 👤 Autor

Cristian Sanchez

## 📄 Licencia

Este proyecto es de código abierto y está disponible para fines educativos.
