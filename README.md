# 🏛️ Civilizaciones Prehispánicas de México

Una aplicación Flutter inmersiva que permite explorar las principales civilizaciones prehispánicas de México a través de una navegación jerárquica de tres niveles.

## 📱 Descripción de la Aplicación

Esta aplicación educativa ofrece una experiencia interactiva para conocer las civilizaciones prehispánicas de México, sus regiones culturales y sitios arqueológicos más importantes. Utiliza navegación jerárquica, animaciones creativas y una interfaz visualmente atractiva.

## 📸 Capturas de Pantalla

### Pantalla Principal - Mapa de Regiones
![Mapa Principal](screenshots/02_main_map.png)

### Selección de Región
![Región Seleccionada](screenshots/03_region_selected.png)

### Timeline de Civilizaciones
![Timeline de Civilizaciones](screenshots/04_civilizations_timeline.png)

### Sitios Arqueológicos
![Sitios Arqueológicos](screenshots/05_archaeological_sites.png)

### Galería de Artefactos
![Galería de Artefactos](screenshots/06_artifacts_gallery.png)

## 🏗️ Estructura de la Aplicación

### Nivel 1: 🗺️ Mapa de Regiones Culturales
**Pantalla:** `MainMapScreen`
- **Diseño Visual:** Mapa estilizado de México con 4 regiones culturales iluminadas
- **Elementos Interactivos:**
  - 4 botones regionales con animaciones pulsantes
  - Hotspots sobre zonas arqueológicas principales
- **Fragments:**
  - `MapFragment`: Mapa principal interactivo
  - `InfoPanelFragment`: Panel lateral con información detallada
- **Transición:** Efecto de zoom con desvanecimiento hacia la región seleccionada

#### Regiones Disponibles:
- **Centro** (Teotihuacán, Aztecas)
- **Sureste** (Mayas, Olmecas) 
- **Occidente** (Tarascos, Chupícuaro)
- **Norte** (Paquimé, Casas Grandes)

### Nivel 2: ⏳ Timeline de Civilizaciones
**Pantalla:** `CivilizationScreen`
- **Diseño Visual:** Timeline horizontal con civilizaciones de la región seleccionada
- **Elementos Interactivos:**
  - Cards deslizables con información de cada civilización
  - Línea temporal con períodos históricos
- **Fragments:**
  - `TimelineFragment`: Línea temporal principal con cards interactivos
- **Transición:** Animación de "portal temporal" con partículas flotantes

### Nivel 3: 🏺 Sitios Arqueológicos y Artefactos
**Pantalla:** `ArchaeologicalSiteScreen`
- **Diseño Visual:** Vista simulada del sitio con puntos interactivos
- **Elementos Interactivos:**
  - Hotspots sobre estructuras importantes
  - Galería de artefactos con selección
  - Panel de información histórica
- **Transición:** Efecto de "excavación arqueológica" con capas que se revelan

## 🎨 Características de Diseño

### Paleta de Colores
- **Primarios:** Ámbar (#FFC107), Índigo oscuro (#16213e)
- **Secundarios:** Marrón arqueológico (#2d1810), Púrpura místico (#4a148c)
- **Acentos:** Gradientes tierra y oro para crear atmósfera antigua

### Animaciones Creativas
1. **Splash a Mapa:** Transición con fade suave (3 segundos)
2. **Mapa a Civilizaciones:** Zoom out + slide up con efecto portal
3. **Civilizaciones a Sitios:** Efecto de excavación por capas

### Elementos Visuales
- Iconografía prehispánica (templos, máscaras, pirámides)
- Gradientes que evocan tierra, oro y antigüedad
- Sombras y efectos de iluminación para profundidad
- Partículas animadas para efectos místicos

## 🛠️ Estructura del Código

```
lib/
├── main.dart                    # Punto de entrada
├── splash_screen.dart           # Pantalla de inicio
├── screens/
│   ├── main_map_screen.dart     # Nivel 1: Mapa de regiones
│   ├── civilization_screen.dart # Nivel 2: Timeline civilizaciones
│   └── archaeological_site_screen.dart # Nivel 3: Sitios y artefactos
├── fragments/
│   ├── map_fragment.dart        # Fragment del mapa interactivo
│   ├── info_panel_fragment.dart # Panel de información lateral
│   └── timeline_fragment.dart   # Timeline de civilizaciones
├── models/
│   ├── cultural_region.dart     # Modelo de regiones culturales
│   └── civilization.dart        # Modelos de civilizaciones y sitios
└── assets/
    └── images/
        └── MapChart_Map.png     # Mapa base de México
```

## 🚀 Instrucciones de Instalación

### Prerrequisitos
- Flutter SDK (versión 3.9.2 o superior)
- Dart SDK
- Android Studio / VS Code
- Dispositivo Android o emulador

### Pasos de Instalación

1. **Clonar el repositorio:**
   ```bash
   git clone [URL_DEL_REPOSITORIO]
   cd flutter_application_1
   ```

2. **Instalar dependencias:**
   ```bash
   flutter pub get
   ```

3. **Verificar configuración:**
   ```bash
   flutter doctor
   ```

4. **Ejecutar en emulador/dispositivo:**
   ```bash
   flutter run
   ```

## 🎯 Funcionalidades Implementadas

### ✅ Requisitos Técnicos Cumplidos

- **Navegación jerárquica de 3 niveles:** ✅ Mapa → Civilizaciones → Sitios
- **Fragments por pantalla:** ✅ Cada Activity tiene múltiples Fragments
- **Layouts únicos:** ✅ Cada nivel tiene diseño visual distintivo
- **Puntos de interés:** ✅ Implementados en los 3 niveles
- **Transiciones creativas:** ✅ Zoom, portal temporal, excavación arqueológica
- **Código limpio:** ✅ Estructura modular con comentarios

### 🌟 Características Adicionales

- **Animaciones avanzadas:** Partículas, efectos de pulsación, transiciones personalizadas
- **Diseño responsivo:** Se adapta a diferentes tamaños de pantalla
- **Interfaz inmersiva:** Gradientes, sombras y efectos visuales envolventes
- **Navegación intuitiva:** Retronavegación automática entre niveles
- **Información educativa:** Datos históricos reales de cada civilización

## 🎮 Interacciones del Usuario

### Nivel 1 - Mapa
- **Tocar región:** Muestra panel de información + navegación al siguiente nivel
- **Hotspots pulsantes:** Indican puntos de interés arqueológico
- **Panel lateral:** Información detallada de la región seleccionada

### Nivel 2 - Civilizaciones  
- **Cards deslizables:** Timeline horizontal con civilizaciones
- **Selección de civilización:** Resalta y permite navegación a sitios
- **Información contextual:** Períodos históricos y logros principales

### Nivel 3 - Sitios Arqueológicos
- **Hotspots en sitios:** Información de estructuras específicas
- **Galería de artefactos:** Selección interactiva con zoom
- **Panel histórico:** Información detallada y audio guías simuladas

## 🏆 Decisiones de Diseño

### Temática Arqueológica
- **Colores tierra:** Evoca excavaciones y antigüedad
- **Iconografía prehispánica:** Conecta visualmente con el contenido
- **Efectos de capas:** Simula proceso de excavación arqueológica

### Navegación Inmersiva
- **Transiciones temáticas:** Cada transición refleja el concepto (portal temporal, excavación)
- **Feedback visual:** Animaciones de selección y confirmación
- **Flujo natural:** Navegación jerárquica lógica e intuitiva

### Experiencia Educativa
- **Información contextual:** Datos históricos precisos
- **Progresión lógica:** De general (regiones) a específico (artefactos)
- **Elementos interactivos:** Mantiene el interés del usuario

## 🚧 Retos y Soluciones

### Reto 1: Animaciones Complejas
**Problema:** Sincronizar múltiples animaciones en transiciones
**Solución:** Uso de `AnimationController` con intervalos y `CurvedAnimation`

### Reto 2: Navegación Jerárquica
**Problema:** Mantener contexto entre pantallas
**Solución:** Paso de parámetros entre screens y manejo de estado local

### Reto 3: Responsive Design
**Problema:** Diferentes tamaños de pantalla
**Solución:** Uso de `MediaQuery` y layouts flexibles con `Positioned` y `Flex`

### Reto 4: Rendimiento de Animaciones
**Problema:** Múltiples animaciones simultáneas
**Solución:** Optimización con `SingleTickerProviderStateMixin` y control de lifecycle

## 🔮 Futuras Mejoras

- [ ] Integración con base de datos de sitios arqueológicos
- [ ] Audio guías reales con narración
- [ ] Realidad aumentada para visualización de sitios
- [ ] Sistema de favoritos y colecciones
- [ ] Modo offline con contenido descargable
- [ ] Gamificación con logros y puntos
- [ ] Integración con GPS para sitios cercanos

## 👥 Equipo de Desarrollo

- **Desarrollador Principal:** [Tu Nombre]
- **Diseño UI/UX:** [Tu Nombre]
- **Investigación Histórica:** Basada en fuentes académicas

## 📄 Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo [LICENSE](LICENSE) para detalles.

## 🙏 Agradecimientos

- Instituto Nacional de Antropología e Historia (INAH)
- Comunidad académica de estudios mesoamericanos
- Flutter Community por recursos y documentación

---

**¡Explora las fascinantes civilizaciones prehispánicas de México! 🇲🇽**
