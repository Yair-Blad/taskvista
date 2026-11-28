# TaskVista

TaskVista es una aplicación móvil hecha en Flutter y el lenguaje de programación Dart para una prueba técnica de desarrollo de software.

La app reúne herramientas de productividad en una sola interfaz: una calculadora de propinas, una lista de tareas con persistencia local y una sección para explorar fotografías mediante la API de Unsplash.

## Caracteristicas

### 1. Calculadora para dar propinas
- Aportación de la cantidad de una cuenta.
- Elección del porcentaje de la propina.
- Propina y total calculados automáticamente.
- Comprobación de importes no válidos.
- Opción para quitar valores.

### 2. Lista de tareas
- Creación de tareas.
- Marcar tareas como hechas.
- Eliminar tareas.
- Ver el progreso de las tareas.
- Persistencia local con SQLite.
- Gestión del estado de la aplicación con Cubit (flutter_bloc).

### 3. Explorador de fotos
- Búsqueda de fotos por palabras clave.
- Visualización de resultados mediante miniaturas.
- Consulta de fotos en detalle.
- Se muestra el título, autor y fuente de las imagenes.
- Integración con la API de Unsplash.

### 4. Personalización de la interfaz
- Colores y estilos únicos para mantener una apariencia coherente.
- Animaciónes de los resultados de la calculadora.
- Transiciones con animación al añadir y completar tareas.
- Icono propio para la app. 

## Tecnologías utilizadas

- **Flutter:** Desarrollo de la app móvil.
- **Dart:** lenguaje de programación.
- **Material UI:** componentes i interfaz de usuario.
- **flutter_bloc:** gestión del estado.
- **SQLite (sqflite):** persistencia local de tareas.
- **Dio:** consumo de servicios HTTP.
- **cached_network_image:** carga y almacenamiento en caché de imágenes.
- **Unsplash API:** búsqueda de fotografías.
- **flutter_launcher_icons:** generación de los iconos de la aplicación.

## Estructura del proyecto

```text
taskvista/
├── lib/
│   ├── core/
│   │   ├── database/
│   │   ├── theme/
│   │   └── widgets/
│   ├── features/
│   │   ├── calculator/
│   │   │   ├── bloc/
│   │   │   ├── pages/
│   │   │   └── widgets/
│   │   ├── tasks/
│   │   │   ├── bloc/
│   │   │   ├── models/
│   │   │   ├── pages/
│   │   │   └── widgets/
│   │   ├── unsplash/
│   │   │   ├── bloc/
│   │   │   ├── models/
│   │   │   ├── pages/
│   │   │   ├── services/
│   │   │   └── widgets/
│   │   └── home_page.dart
│   └── main.dart
├── test/
├── android/
├── ios/
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
├── .gitignore
└── README.md
```

## Requisitos

- Flutter SDK 3.50.1 o compatible.
- Dart SDK 3.14.0 o compatible.
- Android Studio o Visual Studio Code.
- Emulador Android o dispositivo físico.
- Access Key de Unsplash para utilizar el explorador de fotografías.

## Instalación y ejecución

Clonar el repositorio:

```bash
git clone https://github.com/Yair-Blad/taskvista
cd taskvista
```

Instalar las dependencias:

```bash
flutter pub get
```

## Configuración de Unsplash

Para utilizar el explorador de fotografías es necesario configurar el Access Key de una aplicación registrada en Unsplash.

Ejecutar la aplicación indicando el Access Key:

```bash
flutter run --dart-define=UNSPLASH_ACCESS_KEY=TU_ACCESS_KEY
```

Importante: utilizar únicamente el Access Key para las consultas públicas. No utilizar ni publicar el Secret Key. No subir credenciales al repositorio en caso de crear un fork.

## Ejecutar la aplicación

Si no se configura el Access Key, las funciones que dependen de Unsplash no podrán realizar búsquedas.

```bash
flutter run
```

## Pruebas automatizadas

El proyecto cuenta con 24 pruebas automatizadas que verifican el funcionamiento de sus principales módulos.

| Archivo | Pruebas |
|---|---:|
| calculator_page_test.dart | 7 |
| task_cubit_test.dart | 7 |
| unsplash_cubit_test.dart | 6 |
| unsplash_photo_test.dart | 3 |
| widget_test.dart | 1 |
| **Total** | **24** |

Para ejecutar las pruebas:

```bash
flutter test
```

## Validación del proyecto

Para el analizador estático:

```bash
flutter analyze
```

Para comprobar el funcionamiento de las pruebas automatizadas:

```bash
flutter test
```

## Persistencia local de los datos

Las tareas se guardan localmente en una base de datos SQLite. Cuando se cierra y vuelve a abrir la aplicación, los datos permanecen guardados y no es necesario estar conectado a ningún servidor.

## Credenciales y configuración

Los datos de acceso a servicios externos no deben almacenarse directamente en el repositorio.

Para configurar Unsplash, se utilizan variables de compilación (--dart-define), de forma que no se publiquen las credenciales en los archivos del proyecto.

## Autor

App desarrollada como parte de una prueba técnica de Flutter y Dart.