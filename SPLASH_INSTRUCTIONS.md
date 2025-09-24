# Configuración de Splash Screen

## Ubicación de la imagen

Coloca tu imagen de splash en la carpeta:
```
assets/images/
```

## Pasos para agregar tu imagen:

1. **Coloca tu imagen** en la carpeta `assets/images/` que se creó automáticamente
2. **Renombra tu imagen** a `splash_image.png` (o cambia el nombre en el código)
3. **Formatos admitidos**: PNG, JPG, JPEG, GIF, WebP
4. **Tamaño recomendado**: 512x512 píxeles o similar (se ajustará automáticamente)

## Personalización:

En el archivo `lib/splash_screen.dart` puedes modificar:

- **Duración**: Cambia `Duration(seconds: 3)` por el tiempo que desees
- **Nombre de la imagen**: Cambia `'assets/images/splash_image.png'` por el nombre de tu imagen
- **Tamaño de la imagen**: Modifica `width` y `height`
- **Color de fondo**: Cambia `backgroundColor: Colors.white`
- **Texto**: Modifica o elimina el texto `'Mi App Flutter'`
- **Color del indicador de carga**: Cambia el color del `CircularProgressIndicator`

## Ejemplo de estructura:
```
flutter_application_1/
├── assets/
│   └── images/
│       └── tu_imagen_de_splash.png  ← Aquí va tu imagen
├── lib/
│   ├── main.dart
│   └── splash_screen.dart
└── pubspec.yaml
```

## Nota importante:
Después de agregar tu imagen, ejecuta:
```bash
flutter pub get
```

Para refrescar las dependencias y que Flutter reconozca la nueva imagen.