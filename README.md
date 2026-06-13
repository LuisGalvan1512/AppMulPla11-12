# Galvan App 📱

**Galvan App** es una aplicación de prototipo visual desarrollada en **Flutter** para laboratorios de desarrollo móvil multiplataforma. La interfaz está inspirada en las pautas de diseño de iOS (Human Interface Guidelines), utilizando de manera exclusiva los **Cupertino Widgets** combinados con una experiencia de **Light Mode** (modo claro) elegante y minimalista.

Esta versión implementa una arquitectura modular con componentes de interfaz reutilizables para optimizar el código.

---

## 🎨 Características Visuales

* **Interfaz Light Mode**: Diseño moderno y luminoso con fondos grises claros (`#F2F2F7`) y tarjetas de contenido blancas (`#FFFFFF`).
* **Estilo iOS Moderno**: Inspirado en el lenguaje visual de Apple con bordes redondeados pronunciados, jerarquía de tipografías claras, y espaciados generosos.
* **Componentes Reutilizables**: Reducción de código duplicado mediante widgets personalizados (`CustomCard`, `CustomButton`, `CustomTextField`).
* **Dashboard Interactivo**: Un menú principal remodelado en un panel visual con tarjetas de acceso rápido e indicadores visuales de colores.
* **Transiciones Fluidas**: Pantalla de login animada con efectos de desvanecimiento y deslizamiento hacia arriba (`TweenAnimationBuilder`).
* **Diálogos de Alta Fidelidad**: Alertas Cupertino estilizadas con iconos informativos grandes (como checkmarks verdes de éxito y alertas de advertencia).

---

## ⚙️ Tecnologías Utilizadas

* **Flutter SDK** (Estable)
* **Dart**
* **Cupertino Widgets** (Diseño Nativo iOS)

---

## 📂 Estructura del Proyecto

El código fuente del laboratorio se divide de la siguiente manera:

```
lib/
├── main.dart                 # Punto de entrada que carga el tema y las rutas.
├── routes/
│   └── app_routes.dart       # Mapeo y definición de rutas de navegación.
├── theme/
│   └── app_theme.dart        # Configuración global del tema claro y tipografía iOS.
├── views/
│   ├── login_view.dart       # Pantalla de Login con animación de entrada y Custom Widgets.
│   ├── menu_view.dart        # Dashboard principal con tarjetas de acceso rápido.
│   ├── products_view.dart    # Catálogo de productos con barra de búsqueda y badges de stock.
│   ├── profile_view.dart     # Panel de perfil con avatar y listas de información personal.
│   └── register_product_view.dart # Formulario interactivo con CupertinoFormSection.
└── widgets/
    ├── custom_card.dart      # Contenedor de tarjeta blanco con sombra sutil.
    ├── custom_button.dart    # Botón iOS con soporte para iconos y ancho expandible.
    └── custom_text_field.dart# Campo de entrada con iconos internos y fondo gris suave.
```

---

## 🛠️ Instalación y Ejecución

1. Descarga u obtén los archivos del proyecto.
2. Abre la terminal en el directorio raíz del proyecto y descarga las dependencias:

```bash
flutter pub get
```

3. Ejecuta la aplicación en tu dispositivo o navegador de preferencia:

```bash
flutter run
```
