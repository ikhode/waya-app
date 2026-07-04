# AGENT_RULES.md — Reglas para el Agente de IA (Waya)

> Este archivo es la fuente de verdad para cualquier agente (Gemini, Claude, Copilot, etc.) que trabaje en este proyecto.
> Léelo ANTES de generar o modificar código.

## 1. Contexto del Proyecto
Waya es un ecosistema de movilidad y negocios compuesto por 3 aplicaciones que comparten un núcleo común:
- **waya_client**: App para usuarios finales.
- **waya_driver**: App para conductores.
- **waya_business**: App para comercios/negocios.
- **waya_core**: Paquete compartido con la lógica de negocio, modelos y UI base.

## 2. Stack Técnico Obligatorio
- **Flutter** (Stable) + **Dart**.
- **State Management**: `flutter_riverpod`.
- **Navigation**: `go_router`.
- **Backend**: Firebase (Auth, Firestore, Storage, Cloud Functions).
- **Network**: `dio` para APIs externas.
- **Models**: `freezed` + `json_serializable`.
- **Design System**: Montserrat (Google Fonts) + Material 3.

## 3. Arquitectura (Clean Architecture + Feature-First)
Cada feature debe seguir este patrón:
```
feature_name/
  domain/          # Entidades, casos de uso, interfaces de repositorios (Pure Dart)
  data/            # Implementación de repositorios, data sources (Firebase, API)
  presentation/    # Widgets, Screens, Providers (Riverpod)
```
**Regla de Oro**: El código en `domain/` NUNCA debe importar Flutter ni librerías de infraestructura (Dio, Firebase).

## 4. Reglas de Codificación
- **No duplicar**: Si un widget, modelo o lógica se usa en más de una app, DEBE ir en `waya_core`.
- **Tipado Fuerte**: Evitar `dynamic`. Usar clases y modelos bien definidos.
- **UI Consistente**: Usar `WayaTheme` definido en `waya_core`. No hardcodear colores ni estilos.
- **Firebase**: Toda interacción con Firebase debe estar abstraída en la capa de `data/` del core o la feature.
- **Documentación**: Los agentes deben comentar el código complejo en español.

## 5. Protocolo para Agentes
1. **Investigar**: Antes de crear algo, busca si ya existe en `waya_core`.
2. **Proponer**: Si el cambio es estructural, describe el plan antes de ejecutar.
3. **Verificar**: Asegúrate de que los imports apunten correctamente a `package:waya_core/...`.
4. **No alucinar**: Si no conoces un endpoint o configuración, pregunta al usuario o busca en el código.
