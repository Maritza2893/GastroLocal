# GastroLocal 🍽️

### Descubre el sabor local

## 1. Descripción del proyecto

GastroLocal es una aplicación móvil que desarrollamos con la finalidad de facilitar el descubrimiento de platillos y establecimientos gastronómicos de la Heroica Ciudad de Tlaxiaco, Oaxaca.

La aplicación permite consultar información sobre restaurantes, cocinas económicas, cafeterías y emprendimientos gastronómicos, incluyendo sus platillos, precios, descripciones, imágenes, horarios y datos de contacto.

El proyecto está desarrollado utilizando Flutter para la interfaz de usuario, Spring Boot para la implementación de una API REST y MySQL para el almacenamiento de la información.

## 2. Problemática

Actualmente, algunos establecimientos y emprendimientos gastronómicos locales no cuentan con una plataforma digital centralizada que permita dar a conocer sus productos y servicios.

Esto dificulta que los consumidores puedan descubrir nuevos platillos, consultar precios y conocer las diferentes opciones gastronómicas disponibles en su localidad.

Por esta razón, desarrollamos GastroLocal como una herramienta que facilita el acceso a esta información y contribuye a la difusión de los negocios gastronómicos locales.

## 3. Objetivo general

Desarrollar una aplicación móvil que permita a los usuarios descubrir, consultar y explorar platillos y establecimientos gastronómicos locales mediante una interfaz intuitiva, utilizando una arquitectura organizada y una conexión con una base de datos a través de una API REST.

## 4. Objetivos específicos

- Diseñar una interfaz gráfica intuitiva y fácil de utilizar.
- Implementar una API REST mediante Spring Boot.
- Almacenar la información gastronómica en MySQL.
- Consumir los servicios de la API mediante Dio en Flutter.
- Implementar la navegación entre pantallas utilizando GoRouter.
- Administrar los estados de la aplicación mediante Provider.
- Permitir la búsqueda de platillos por nombre.
- Implementar un sistema de favoritos con almacenamiento local.
- Aplicar una arquitectura Feature First para facilitar el mantenimiento del proyecto.
- Gestionar el desarrollo colaborativo mediante Git, GitHub, ramas y Pull Requests.

## 5. Funcionalidades principales

| Funcionalidad | Descripción |
|---|---|
| Inicio | Presenta el catálogo general de platillos disponibles. |
| Explorar | Permite consultar las categorías gastronómicas. |
| Listado de platillos | Muestra los platillos correspondientes a una categoría. |
| Detalle del platillo | Presenta imagen, nombre, precio, descripción y establecimiento. |
| Buscar | Permite buscar platillos mediante su nombre. |
| Establecimientos | Presenta los negocios gastronómicos y permite filtrarlos por tipo. |
| Detalle del establecimiento | Muestra información, horarios, dirección y menú del negocio. |
| Favoritos | Permite guardar y eliminar platillos favoritos mediante el icono de corazón. |
| Contacto | Permite abrir WhatsApp cuando el establecimiento cuenta con un número de contacto configurado. |

## 6. Pantallas de la aplicación

La aplicación está conformada por nueve pantallas:

1. Splash Screen.
2. Inicio.
3. Explorar categorías.
4. Listado de platillos.
5. Detalle del platillo.
6. Establecimientos.
7. Detalle del establecimiento.
8. Buscar.
9. Favoritos.

La navegación principal está conformada por cinco opciones:

- Inicio.
- Explorar.
- Buscar.
- Negocios.
- Favoritos.

## 7. Categorías gastronómicas

- Comida tradicional.
- Comida casera.
- Comida rápida.
- Cafeterías.
- Postres.

## 8. Tipos de establecimientos

- Restaurantes.
- Cocinas económicas.
- Cafeterías.
- Emprendimientos.

## 9. Tecnologías utilizadas

### Frontend

| Tecnología | Función |
|---|---|
| Flutter | Desarrollo de la aplicación móvil. |
| Dart | Lenguaje de programación. |
| Dio | Consumo de la API REST. |
| Provider | Administración de estados globales. |
| GoRouter | Gestión de rutas y navegación. |
| SharedPreferences | Almacenamiento local de favoritos. |
| Google Fonts | Implementación de tipografías. |
| URL Launcher | Apertura de enlaces externos y WhatsApp. |
| Material 3 | Diseño de componentes visuales. |

### Backend

| Tecnología | Función |
|---|---|
| Java 21 | Lenguaje de programación del servidor. |
| Spring Boot 3.5.7 | Desarrollo del backend. |
| Spring Web | Implementación de servicios REST. |
| Spring Data JPA | Acceso y gestión de datos. |
| Hibernate | Mapeo entre entidades y tablas. |
| MySQL Connector | Conexión con MySQL. |
| Lombok | Reducción de código repetitivo. |
| Maven | Gestión de dependencias y compilación. |

### Base de datos y herramientas

- MySQL Server.
- MySQL Workbench.
- Git.
- GitHub.
- Visual Studio Code.
- Android Studio.
- Postman.

## 10. Arquitectura del proyecto

Implementamos una arquitectura Feature First en Flutter, organizando los archivos de acuerdo con las funcionalidades de la aplicación.

Esta organización permite separar las responsabilidades, reutilizar componentes y facilitar el mantenimiento del código.

### Estructura general

```text
GastroLocal/
├── backend/
│   ├── src/
│   │   └── main/
│   │       ├── java/
│   │       └── resources/
│   └── pom.xml
├── database/
│   ├── 01_crear.sql
│   └── 02_datos_ejemplo.sql
├── gastrolocal_app/
│   ├── lib/
│   ├── test/
│   └── pubspec.yaml
├── .gitignore
└── README.md
```

### Estructura del frontend

```text
lib/
├── core/
│   ├── constants/
│   ├── routes/
│   ├── states/
│   └── theme/
├── shared/
│   └── widgets/
├── features/
│   ├── catalogo/
│   ├── splash/
│   ├── inicio/
│   ├── categorias/
│   ├── platillos/
│   ├── establecimientos/
│   ├── buscar/
│   └── favoritos/
└── main.dart
```

### Estructura del backend

```text
com.gastrolocal.backend/
├── config/
├── controller/
├── dto/
├── entity/
├── repository/
├── service/
└── GastrolocalApplication.java
```

### Responsabilidades de las capas

- Controller: recibe las solicitudes HTTP.
- Service: procesa la información solicitada.
- Repository: realiza las consultas a la base de datos.
- Entity: representa las tablas de MySQL.
- DTO: permite transferir la información mediante la API.
- ApiService: realiza las peticiones HTTP desde Flutter.
- Repository de Flutter: transforma las respuestas en modelos.
- Provider: administra y comparte los estados de la aplicación.
- Screens: presentan la información al usuario.
- Widgets: contienen componentes visuales reutilizables.

## 11. Funcionamiento del sistema

El funcionamiento de GastroLocal se basa en una comunicación entre la aplicación móvil, la API REST y la base de datos.

```mermaid
flowchart TD
    A[Usuario] --> B[Pantallas Flutter]
    B --> C[Provider]
    C --> D[CatalogoRepository]
    D --> E["ApiService (Dio)"]
    E --> F["API REST (Spring Boot)"]
    F --> G[Controller]
    G --> H[Service]
    H --> I[Repository JPA]
    I --> J[(MySQL)]
```

Cuando el usuario ingresa a la aplicación, Flutter realiza una petición HTTP mediante Dio.

Spring Boot recibe la solicitud, consulta la información almacenada en MySQL y devuelve una respuesta en formato JSON.

Posteriormente, Flutter convierte la información en objetos Dart y Provider notifica a las pantallas para actualizar su contenido.

## 12. Base de datos

La base de datos utilizada se denomina `gastrolocal` y está conformada por tres tablas principales.

### Tabla categorias

| Campo | Descripción |
|---|---|
| id_categoria | Identificador de la categoría. |
| nombre | Nombre de la categoría. |
| imagen | Ruta de la imagen. |

### Tabla establecimientos

| Campo | Descripción |
|---|---|
| id_establecimiento | Identificador del establecimiento. |
| nombre | Nombre del negocio. |
| tipo | Tipo de establecimiento. |
| descripcion | Información general del negocio. |
| direccion | Ubicación del establecimiento. |
| horario | Horario de atención. |
| telefono | Número de contacto. |
| imagen | Ruta de la imagen. |

### Tabla platillos

| Campo | Descripción |
|---|---|
| id_platillo | Identificador del platillo. |
| nombre | Nombre del platillo. |
| descripcion | Información del platillo. |
| precio | Precio del producto. |
| imagen | Ruta de la imagen. |
| id_categoria | Categoría a la que pertenece. |
| id_establecimiento | Negocio que ofrece el platillo. |

### Diagrama entidad-relación

```mermaid
erDiagram
    CATEGORIAS ||--o{ PLATILLOS : "clasifica"
    ESTABLECIMIENTOS ||--o{ PLATILLOS : "ofrece"

    CATEGORIAS {
        bigint id_categoria PK
        varchar nombre
        varchar imagen
    }

    ESTABLECIMIENTOS {
        bigint id_establecimiento PK
        varchar nombre
        varchar tipo
        varchar descripcion
        varchar direccion
        varchar horario
        varchar telefono
        varchar imagen
    }

    PLATILLOS {
        bigint id_platillo PK
        varchar nombre
        varchar descripcion
        decimal precio
        varchar imagen
        bigint id_categoria FK
        bigint id_establecimiento FK
    }
```

## 13. API REST

La API REST permite consultar la información almacenada en la base de datos.

URL base del servidor:

```text
http://localhost:8080/api/
```

### Endpoints

| Método | Endpoint | Descripción |
|---|---|---|
| GET | /api/catalogo | Obtiene el catálogo general. |
| GET | /api/categorias | Obtiene todas las categorías. |
| GET | /api/platillos | Obtiene todos los platillos. |
| GET | /api/platillos/{id} | Consulta un platillo específico. |
| GET | /api/platillos/categoria/{id} | Consulta platillos por categoría. |
| GET | /api/platillos/buscar?nombre=mole | Busca platillos por nombre. |
| GET | /api/establecimientos | Obtiene todos los establecimientos. |
| GET | /api/establecimientos/{id} | Consulta un establecimiento. |
| GET | /api/establecimientos/{id}/platillos | Obtiene el menú del establecimiento. |

La aplicación está orientada a la consulta de información, por lo que utiliza principalmente peticiones GET. La administración de los registros se realiza desde MySQL Workbench.

## 14. Administración de estados

Utilizamos Provider y ChangeNotifier para administrar la información compartida entre las diferentes pantallas.

Los estados permiten representar las siguientes situaciones:

- Estado inicial.
- Carga de información.
- Carga exitosa.
- Información vacía.
- Error de conexión o de consulta.

También implementamos un Provider para administrar los platillos favoritos y mantener actualizada la interfaz cuando el usuario agrega o elimina un elemento.

## 15. Sistema de favoritos

Los usuarios pueden guardar sus platillos favoritos mediante el icono de corazón.

Utilizamos SharedPreferences para almacenar los identificadores de los platillos en el dispositivo, permitiendo conservar los favoritos después de cerrar la aplicación.

Esta funcionalidad no requiere iniciar sesión ni crear una cuenta.

## 16. Diseño de interfaz de usuario

Para mantener una identidad visual consistente, centralizamos los colores, tipografías, dimensiones y estilos en archivos globales.

### Paleta de colores

| Color | Código hexadecimal | Aplicación |
|---|---|---|
| Terracota | #B54835 | Color principal. |
| Mostaza | #D99B45 | Elementos secundarios. |
| Verde oliva | #647B4D | Acciones complementarias. |
| Crema | #FAF6EF | Fondo de las pantallas. |
| Café oscuro | #382C26 | Textos principales. |
| Blanco | #FFFFFF | Tarjetas y superficies. |

### Tipografías

- Poppins: títulos y encabezados.
- Inter: textos, descripciones y contenido general.

### Archivos globales de diseño

- app_colors.dart
- app_typography.dart
- app_dimensions.dart
- app_theme.dart

## 17. Instalación y ejecución

### Requisitos previos

- Java JDK 21.
- Maven 3.9 o superior.
- Flutter SDK 3.32 o posterior.
- MySQL Server.
- MySQL Workbench.
- Android Studio.
- Emulador Android.
- Git.

### Paso 1. Clonar el repositorio

```bash
git clone https://github.com/Maritza2893/GastroLocal.git
cd GastroLocal
```

### Paso 2. Crear la base de datos

Abrir MySQL Workbench y ejecutar el archivo:

```text
database/01_crear.sql
```

Este archivo crea la base de datos `gastrolocal`.

Las tablas se generan automáticamente mediante Hibernate al iniciar Spring Boot.

### Paso 3. Configurar la conexión con MySQL

El archivo de configuración se encuentra en:

```text
backend/src/main/resources/application.properties
```

Configuración principal:

```properties
spring.application.name=gastrolocal
spring.datasource.url=jdbc:mysql://localhost:3306/gastrolocal?useSSL=false&serverTimezone=UTC
spring.datasource.username=${DB_USER:root}
spring.datasource.password=${DB_PASSWORD:}
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
spring.jpa.open-in-view=false
server.port=8080
```

Configurar las credenciales localmente mediante variables de entorno.

En PowerShell:

```powershell
$env:DB_USER = "root"
$env:DB_PASSWORD = "TU_CONTRASEÑA"
```

No se deben publicar contraseñas reales en GitHub.

### Paso 4. Ejecutar el backend

```bash
cd backend
mvn spring-boot:run
```

El servidor estará disponible en:

```text
http://localhost:8080
```

### Paso 5. Insertar los registros iniciales

Después de que Hibernate genere las tablas, ejecutar desde MySQL Workbench:

```text
database/02_datos_ejemplo.sql
```

Este archivo contiene las categorías, establecimientos y platillos de ejemplo.

Si la base de datos ya contiene registros, comprobar los identificadores antes de ejecutar el script.

### Paso 6. Comprobar la API REST

Abrir en el navegador o Postman:

```text
http://localhost:8080/api/catalogo
```

La respuesta debe contener la información del catálogo en formato JSON.

### Paso 7. Preparar Flutter

Desde la raíz del proyecto:

```bash
cd gastrolocal_app
```

Si todavía no existen los archivos de plataforma de Flutter, generarlos mediante:

```bash
flutter create --platforms=android,ios,web --project-name gastrolocal .
```

No utilizar la opción `--overwrite`.

Instalar las dependencias:

```bash
flutter pub get
```

### Paso 8. Configurar Android

Verificar que el archivo AndroidManifest.xml principal tenga el permiso de internet:

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

Para las pruebas locales mediante HTTP, configurar el atributo `android:usesCleartextTraffic="true"` en el elemento application del manifiesto de depuración.

Esta configuración debe utilizarse únicamente para el desarrollo local.

### Paso 9. Ejecutar la aplicación

Iniciar el emulador Android y ejecutar:

```bash
flutter run
```

La dirección utilizada para conectar el emulador con Spring Boot es:

```text
http://10.0.2.2:8080/api/
```

## 18. Incorporación de emprendimientos

Se amplió el catálogo gastronómico mediante la incorporación de tres emprendimientos y siete platillos adicionales.

| Emprendimiento | Platillos |
|---|---|
| Dulce Tentación | Brownie de chocolate, cheesecake de fresa y galletas de chocolate. |
| Antojitos Artesanales | Tacos dorados y quesadillas. |
| Delicias Caseras | Caldo de pollo y flan casero. |

Los registros se encuentran en:

```text
database/02_datos_ejemplo.sql
```

Las imágenes se almacenan en:

```text
backend/src/main/resources/static/imagenes/
```

Esta actualización permite ampliar el catálogo sin modificar los modelos, controladores ni pantallas de Flutter.

Los datos son ficticios y las imágenes son ilustrativas, utilizadas con fines académicos.

## 19. Desarrollo colaborativo

Para la gestión del proyecto utilizamos Git y GitHub, organizando el desarrollo mediante ramas independientes por funcionalidad.

### Ramas principales

- `main`: versión estable del proyecto.
- `develop`: integración de funcionalidades.
- `feature/*`: desarrollo de funcionalidades independientes.
- `docs/*`: documentación del proyecto.

### Ramas por funcionalidad

| Rama | Responsabilidad |
|---|---|
| feature/categorias | Gestión de categorías. |
| feature/platillos | Gestión de platillos. |
| feature/establecimientos | Gestión de establecimientos. |
| feature/api-catalogo | Integración de la API del catálogo. |
| feature/flutter-base | Organización del proyecto Flutter. |
| feature/consumo-api | Consumo de servicios REST. |
| feature/estados-catalogo | Administración de estados. |
| feature/navegacion | Implementación de GoRouter. |
| feature/favoritos | Gestión de favoritos. |
| feature/buscar | Búsqueda de platillos. |
| feature/datos-iniciales | Registros iniciales de MySQL. |
| feature/datos-emprendimientos | Incorporación de emprendimientos. |
| docs/documentacion-proyecto | Documentación general. |

### Flujo de trabajo

```mermaid
flowchart TD
    A[develop] --> B[Rama por funcionalidad]
    B --> C[Desarrollo]
    C --> D[Commits]
    D --> E[Push a GitHub]
    E --> F[Pull Request]
    F --> G["Revisión del colaborador"]
    G --> H[Merge a develop]
    H --> I[Pull Request final]
    I --> J[main]
```

Cada integrante desarrolla las funcionalidades asignadas en ramas independientes, registra sus avances mediante commits descriptivos y solicita la integración mediante Pull Requests.

La revisión de los cambios permite identificar errores y mantener organizada la integración del proyecto.

### Convención de commits

| Prefijo | Uso |
|---|---|
| feat | Incorporación de funcionalidades. |
| fix | Corrección de errores. |
| style | Cambios visuales. |
| refactor | Reorganización del código. |
| docs | Actualización de documentación. |
| test | Incorporación de pruebas. |
| config | Cambios de configuración. |

## 20. Distribución de responsabilidades

### Integrante 1

- Configuración de la conexión con MySQL.
- Implementación de categorías y platillos en el backend.
- Desarrollo de modelos de categorías y platillos.
- Implementación del diseño global.
- Desarrollo de componentes reutilizables.
- Desarrollo de Splash Screen e Inicio.
- Desarrollo de categorías y detalle de platillos.
- Pruebas y documentación de sus funcionalidades.

### Integrante 2

- Implementación de establecimientos en el backend.
- Integración de la API general del catálogo.
- Configuración de dependencias de Flutter.
- Implementación del consumo de API mediante Dio.
- Administración de estados mediante Provider.
- Implementación de navegación mediante GoRouter.
- Desarrollo de establecimientos y sus detalles.
- Implementación de búsqueda y favoritos.
- Incorporación de registros e imágenes.
- Pruebas y documentación de sus funcionalidades.

## 21. Pruebas del sistema

Para comprobar el funcionamiento del proyecto se consideran los siguientes casos de prueba:

| Prueba | Resultado esperado |
|---|---|
| Conexión con MySQL | El backend establece correctamente la conexión. |
| Consulta del catálogo | La API devuelve información en formato JSON. |
| Pantalla de inicio | Se visualizan los platillos. |
| Categorías | Se muestran los platillos correspondientes. |
| Búsqueda | Se encuentran platillos por nombre. |
| Establecimientos | Se muestran los negocios gastronómicos. |
| Emprendimientos | Se muestran los negocios del tipo seleccionado. |
| Detalle | Se presenta la información correspondiente. |
| Favoritos | Se agregan y eliminan platillos correctamente. |
| Persistencia | Los favoritos se conservan al reiniciar. |
| Error de conexión | Se muestra un mensaje y una opción de reintento. |

### Comandos de verificación

Desde la carpeta de Flutter:

```bash
flutter analyze
flutter test
```

Desde la carpeta del backend:

```bash
mvn test
```

## 22. Alcance y limitaciones

GastroLocal está orientado a la consulta y exploración de información gastronómica.

La aplicación no contempla:

- Registro e inicio de sesión.
- Compras en línea.
- Carrito de compras.
- Pagos electrónicos.
- Servicio de entrega a domicilio.
- Administración de negocios desde la aplicación.
- Calificaciones y reseñas.

Los registros gastronómicos son demostrativos y deberán sustituirse por información autorizada antes de una implementación real.

## 23. Integrantes del equipo

| Integrante | Carrera |
|---|---|
| Nombre del integrante 1 | Ingeniería en Sistemas Computacionales |
| Nombre del integrante 2 | Ingeniería en Sistemas Computacionales |

## 24. Conclusión

El desarrollo de GastroLocal nos permitió integrar diferentes tecnologías para construir una aplicación móvil conectada a una base de datos mediante una API REST.

Asimismo, fortalecimos nuestros conocimientos sobre arquitectura de software, consumo de servicios, administración de estados, navegación, diseño de interfaces y desarrollo colaborativo mediante Git y GitHub.

La organización del proyecto facilita su mantenimiento y permite incorporar nuevos establecimientos y platillos sin realizar modificaciones importantes en la estructura de la aplicación.

---

**GastroLocal — Descubre el sabor local**

Proyecto desarrollado con fines académicos.
