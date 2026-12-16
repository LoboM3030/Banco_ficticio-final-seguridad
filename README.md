# 🏦 Banco Ficticio — Prevención de Broken Function Level Authorization (API5 / BFLA)

Aplicación web desarrollada en **Python** con **Flask** orientada a demostrar controles de acceso a nivel de función frente a la vulnerabilidad **API5: Broken Function Level Authorization (BFLA)**, separando rutas y responsabilidades según el perfil de usuario.

## 🧱 Estructura y módulos
* **Autenticación (`/auth`):** gestión de acceso de usuarios.
* **Roles diferenciados (`/administrador`, `/empleado`, `/cliente`):** blueprints separados para aislar las rutas y operaciones de cada rol.
* **Base de datos (`init_db()`):** inicialización automática al iniciar la aplicación con manejo de errores y registro crítico si falla.
* **Logging (`app.log`):** registro de eventos, información y errores con formato de fecha y nivel de severidad.
* **Vista principal (`/`):** renderizado de `index.html` con carpetas de plantillas y archivos estáticos configuradas.

## 🛠️ Tecnologías
* **Backend:** Python, Flask
* **Arquitectura:** Flask Blueprints y configuración modular (`app/auth`, `app/administrador`, `app/empleado`, `app/cliente`, `app/utils`)
* **Observabilidad:** módulo `logging` de Python (`app.log`)
