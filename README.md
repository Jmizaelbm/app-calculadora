# Calculadora Minimalista Flutter

## 📝 Descripción

Este es un **proyecto de práctica** para aprender desarrollo con **Flutter**. Se trata de una calculadora minimalista que implementa las operaciones básicas (+, -, ×, ÷) con una interfaz limpia y responde al tema del dispositivo (modo claro/oscuro).

## ✨ Características

- ✅ Operaciones matemáticas básicas (suma, resta, multiplicación, división)
- ✅ Botón de porcentaje
- ✅ Borrado (C) y borrado de último dígito (⌫)
- ✅ Soporte para decimales
- ✅ Tema adaptativo (claro/oscuro) según el sistema
- ✅ Interfaz minimalista y responsiva
- ✅ Prevención de división entre cero

## 🛠️ Tecnologías

- **Flutter** 2.17.0+
- **Dart**
- **Material Design**

## 🚀 Instalación y uso

### Requisitos previos
- Flutter SDK instalado
- Un emulador o dispositivo iOS/Android

### Pasos para ejecutar

1. **Clona el repositorio**
   ```bash
   git clone https://github.com/tu-usuario/app-calculadora.git
   cd app-calculadora
   ```

2. **Instala las dependencias**
   ```bash
   flutter pub get
   ```

3. **Ejecuta la aplicación**
   ```bash
   flutter run
   ```

## 📱 Instalación en dispositivo real

### En iPhone
```bash
flutter run -v
```
(Requiere Mac con Xcode configurado)

### En Android
```bash
flutter run
```
(Requiere Android Studio o SDK configurado)

## 📂 Estructura del proyecto

```
lib/
├── main.dart              # Pantalla principal y lógica de calculadora
├── themes.dart            # Temas claro y oscuro
└── widgets/
    └── calc_button.dart   # Componente botón personalizado
```

## 🎓 Propósito educativo

Este proyecto fue creado con fines educativos para practicar:
- Gestión de estado con `setState`
- Creación de widgets personalizados
- Implementación de temas en Flutter
- Diseño responsivo
- Manejo de eventos y lógica de calculadora

## 📄 Licencia

Este proyecto es de código abierto y se proporciona "tal cual" para fines educativos.

---

**Nota**: Este es un proyecto de práctica y no debe ser usado en producción.
