# Arq-Inventarios

Este proyecto es una mini aplicación de ejemplo diseñada para demostrar, de forma simple, varios flujos esenciales dentro de un sistema de inventarios. La aplicación acompaña los diagramas UML desarrollados previamente, incluyendo casos de uso y diagramas de secuencia. Todas las funciones usan datos locales simulados y están implementadas con SwiftUI y una arquitectura MVVM simplificada.

# Funcionalidades principales

La pantalla inicial contiene cuatro módulos que representan procesos comunes de inventario:

1. Conteo y conciliación

Permite crear un conteo físico, capturar cantidades, conciliar con el inventario registrado, detectar diferencias y aplicar ajustes locales. Esta pantalla corresponde al diagrama de secuencia de conteo físico, conciliación y ajustes.

![Simulator Screen Recording - iPhone 16 - 2025-11-24 at 20 46 19](https://github.com/user-attachments/assets/b02df3e2-4235-4a62-b39e-279d1eb4d248)

2. Reabasto

Genera sugerencias de reabasto con base en existencias simuladas, permite seleccionar productos que requieren compra y produce una orden de reabasto que se notifica a Finanzas. Esta funcionalidad está basada en el diagrama de generación de sugerencias y órdenes de compra.

![Simulator Screen Recording - iPhone 16 - 2025-11-24 at 20 46 37](https://github.com/user-attachments/assets/10483b2c-3140-4c73-8e40-461d4cd79cd3)

3. Registro de entrada

Permite registrar entradas de mercancía seleccionando productos y almacenes desde listas predeterminadas. Al registrar una entrada se actualizan las existencias locales y se muestra una tabla con el inventario por almacén. Esta vista implementa el diagrama de registro de entrada de mercancía.

![Simulator Screen Recording - iPhone 16 - 2025-11-24 at 20 47 15](https://github.com/user-attachments/assets/11056b31-8a5f-47b1-b782-e7435636059f)

4. Sincronización externa

Simula la sincronización manual con una plataforma externa mostrando inventario local y externo. Se usa una espera simulada para representar el envío y procesamiento de datos, y al finalizar se muestran ambas cantidades sincronizadas. Esta función está basada en el diagrama de secuencia de sincronización manual con sistema externo.

![Simulator Screen Recording - iPhone 16 - 2025-11-24 at 20 47 31](https://github.com/user-attachments/assets/e3a73e97-afd4-4c48-b63d-6b201a108844)

# Arquitectura utilizada

El proyecto sigue una estructura ligera basada en:

Views (SwiftUI): Interfaz de usuario.

ViewModels (ObservableObject): Controlan la lógica de presentación y actúan como intermediarios entre la UI y los servicios.

Services: Contienen la lógica del negocio correspondiente a cada módulo.

Repositories: Almacenan y mantienen los datos simulados.

# Objetivo educativo

Este proyecto sirve como guía práctica para visualizar cómo se transforman los diagramas UML en código Swift real. Cada módulo refleja directamente un diagrama asociado, permitiendo relacionar los flujos documentados con una implementación funcional.

# Ejecución

Abrir el proyecto en Xcode 15 o superior.

Ejecutar en el simulador o dispositivo físico.

Usar la pantalla principal para navegar entre los módulos y probar cada flujo.

# Notas finales

El proyecto utiliza únicamente datos locales y está diseñado para fines educativos. Puede extenderse para trabajar con bases de datos reales, servicios remotos o reglas más complejas si se requiere.
