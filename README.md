# 🥟 Don Salvatore · Pedidos Online & Gestión por WhatsApp

![HTML5](https://shields.io)
![CSS3](https://shields.io)
![JavaScript](https://shields.io)
![PWA](https://shields.io)
![Supabase](https://shields.io)
![Vercel](https://shields.io)

**Progressive Web App (PWA)** desarrollada para digitalizar y agilizar la toma de pedidos de una rotisería artesanal. Combina la simplicidad de envío directo por **WhatsApp** con la robustez de una base de datos en **Supabase** y un panel administrativo en tiempo real.

🌐 **Demo en producción:** [don-salvatore.vercel.app](https://don-salvatore.vercel.app/)  
> ⚠️ *Nota: Es un comercio real en operación. Por favor, evitar el envío de pedidos de prueba.*

---

## ✨ Características principales

### 🛒 Experiencia del Cliente (`index.html`)
* **Cálculo inteligente de promociones:** El carrito detecta automáticamente si el cliente suma 12 unidades de un mismo sabor (*Docena clásica*) o 12 unidades variadas (*Docena Mix*) para aplicar la tarifa correspondiente sin intervención manual.
* **Checkout optimizado para WhatsApp:** Genera un resumen estructurado con detalle de sabores, modalidad (retiro o envío), método de pago y aclaraciones, listo para enviar con un clic.
* **Geolocalización integrada:** Permite compartir la ubicación exacta para calcular costos de envío a domicilio.
* **Recordatorio en Calendario:** Opción integrada para que el cliente agende el horario de retiro o entrega de su pedido.
* **Instalable (PWA):** Funciona como aplicación nativa en móviles gracias a `manifest.json` y `sw.js`, con respaldo *offline* del catálogo.

### ⚙️ Panel de Administración (`admin.html` y `listo.html`)
* **Gestión en tiempo real:** Recepción instantánea de pedidos mediante **Supabase Realtime** sin necesidad de recargar la página.
* **Notificaciones rápidas:** Integración directa con WhatsApp para avisar al cliente con un toque cuando su pedido está listo para retirar o en camino.
* **Acceso restringido:** Autenticación protegida mediante **Supabase Auth**.

---

## 📸 Capturas de pantalla

> 💡 *Tip: Creá una carpeta `/docs` o `/screenshots` en tu repositorio, subí dos capturas (una del catálogo en celular y otra del panel admin) y reemplazá estas rutas:*

| Catálogo & Carrito (Mobile) | Panel de Administración |
| :---: | :---: |
| ![Catálogo Don Salvatore](docs/screenshot-catalogo.png) | ![Panel Admin](docs/screenshot-admin.png) |

---

## 🏗️ Arquitectura y Estructura del Proyecto

El proyecto está construido bajo una arquitectura **sin dependencias ni pasos de compilación (*zero-build*)**, priorizando tiempos de carga ultrarrápidos y mantenimiento sencillo:

```text
├── index.html           # Catálogo interactivo, lógica de carrito, geolocalización y checkout
├── admin.html           # Panel de gestión de pedidos en tiempo real (protegido)
├── listo.html           # Vista auxiliar no indexada para disparar avisos de "Pedido listo"
├── config.js            # Variables de entorno públicas (URL Supabase, teléfonos, alias de pago)
├── manifest.json        # Configuración de instalación PWA
├── sw.js                # Service Worker (estrategia de caché selectiva)
└── supabase/
    └── schema.sql       # Definición de tabla `ds_pedidos` y políticas de seguridad (RLS)
```

> 🛠️ **Mantenimiento rápido:** Los precios unitarios, valores de docenas y disponibilidad de sabores se gestionan centralizados al inicio del bloque `<script>` en `index.html`.

---

## 🔒 Seguridad y Buenas Prácticas

* **Row Level Security (RLS):** Aunque la *publishable key* de Supabase es pública por diseño en `config.js`, las políticas en PostgreSQL garantizan que los usuarios anónimos **únicamente** puedan hacer `INSERT` de pedidos válidos. Solo el usuario administrador autenticado tiene permisos de lectura (`SELECT`) y actualización de estados (`UPDATE`).
* **Privacidad de rutas internas:** Tanto `admin.html` como `listo.html` incluyen etiquetas `noindex` para evitar su aparición en motores de búsqueda.
* **Caché segura:** El Service Worker (`sw.js`) excluye explícitamente las peticiones a la API de Supabase y las vistas administrativas para evitar exposición de datos sensibles en dispositivos compartidos.

---

## 🚀 Despliegue e Instalación

1. **Clonar el repositorio:**
   ```bash
   git clone https://github.com
   ```
2. **Configurar Base de Datos (Supabase):**
   * Creá un nuevo proyecto en [Supabase](https://supabase.com).
   * Ejecutá el contenido de `supabase/schema.sql` en el **SQL Editor**.
   * En **Authentication > Users**, creá el usuario administrador y luego deshabilitá los nuevos registros públicos (*Enable sign ups: OFF*).
3. **Variables de configuración:**
   * Editá `config.js` con la URL de tu proyecto, la `anon/publishable key`, los teléfonos de recepción, el email del administrador y el alias bancario.
4. **Deploy:**
   * Conectá el repositorio a **Vercel** seleccionando el preset *"Other"* (sin comando de build ni directorio de salida específico).

---

## 👩‍💻 Autoría

Desarrollado por **Verónica L. Franceschini** ([@VFranceschini-Dev](https://github.com/VFranceschini-Dev)) bajo la marca **Aditron Tech**.

