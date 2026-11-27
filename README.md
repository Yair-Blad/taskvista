# TaskVista

TaskVista es una aplicación móvil hecha en Flutter y el lenuaje de programación Dart para una prueba técnica de desarrollo de software.

La app reúne herramientas de productividad en una sola interfaz: una calculadora de propinas, una lista de tareas con persistencia local y una sección para explorar fotografías mediante la API de Unsplash.

## Caracteristicas

### 1. Calculadora para dar propinas
- Aportación de la cantidad de una cuenta.
- Elección del porcentaje de la propina.
- Propina y total calculados automáticamente.
- Comprobación de importes no válidos.
Opción para quitar valores.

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
- Integración con la API de Unsplash.

> Estado: aún pendiente por implementar.

## Tecnologías utilizadas

- **Flutter:** desarrollo de la aplicación móvil.
- **Dart:** lenguaje de programación.
- **Material UI:** componentes y diseño de interfaz.
- **flutter_bloc:** administración del estado.
- **SQLite (sqflite):** persistencia local de tareas.
- **Dio:** consumo de servicios HTTP.
- **cached_network_image:** carga y almacenamiento en caché de imágenes.
- **Unsplash API:** búsqueda de fotografías.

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

Ejecutar la aplicación:

```bash
flutter run
```

## Validación del proyecto

para el analizador estático:

```bash
flutter analyze
```

Ejecutar las pruebas:

```bash
flutter test
```

## Persistencia de datos local

Los trabajos se guardan localmente con SQLite. Al cerrar y volver a abrir la aplicación, se mantiene la información, sin necesidad de estar conectado a un servidor.

## Credenciales y configuración

Los datos de acceso a servicios externos no deben guardarse en el repositorio.

Las variables de configuración locales serán las que determinen la configuración de Unsplash, de forma que no se publiquen claves privadas o archivos sensibles.

## Autor

App desarrollada como parte de una prueba técnica de Flutter y Dart.