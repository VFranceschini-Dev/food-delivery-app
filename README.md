# Don Salvatore · Pedidos por WhatsApp

Web app (PWA) para que los clientes de una rotisería armen su pedido de empanadas y lo envíen por WhatsApp. Cada pedido se registra en Supabase y se gestiona desde un panel de administración con avisos al cliente por WhatsApp.

**Sitio en producción:** https://don-salvatore.vercel.app/ (por favor, no enviar pedidos de prueba)

<!-- Agregar capturas en docs/ (menú, pedido, panel admin) y mostrarlas acá -->

## Cómo funciona

```mermaid
flowchart LR
  A[Cliente arma el pedido\nindex.html] -->|Enviar por WhatsApp| B[WhatsApp del local]
  A -->|INSERT anónimo| C[(Supabase\nds_pedidos + RLS)]
  C -->|SELECT / UPDATE solo admin| D[Panel admin\nadmin.html]
  D -->|Confirmar / listo / en camino| E[WhatsApp al cliente]
  D -->|Armar aviso| F[listo.html\nplantilla de aviso]
```

## Stack

HTML + CSS + JavaScript sin build · PWA (`manifest.json`, `sw.js`) · Supabase (Postgres, Auth, Realtime, RLS) · Vercel.

## Estructura

| Archivo | Función |
|---|---|
| `index.html` | Catálogo, carrito, fecha de entrega y envío por WhatsApp |
| `admin.html` | Panel de pedidos (login con Supabase Auth, avisos en tiempo real) |
| `listo.html` | Página no indexada para armar el aviso de "pedido listo" |
| `config.js` | Teléfonos, URL y clave pública de Supabase, email del admin, alias |
| `supabase/schema.sql` | Tabla `ds_pedidos` y políticas de seguridad |
| `sw.js` / `manifest.json` | PWA: instalable y con respaldo offline |

Precios y sabores se editan al inicio del `<script>` de `index.html`.

## Puesta en marcha

1. Creá un proyecto en Supabase y ejecutá `supabase/schema.sql` en el SQL Editor.
2. Completá `config.js` con la URL y la *publishable key* del proyecto, los teléfonos, el email del admin y el alias.
3. En Authentication, creá la cuenta del admin y luego **deshabilitá los registros nuevos**.
4. Desplegá en Vercel (framework "Other", sin comando de build).

## Seguridad

- La clave `sb_publishable_…` es pública por diseño; la protección real son las políticas RLS: el público solo puede **insertar** pedidos válidos y únicamente el email del admin puede leerlos o cambiarles el estado.
- El service worker no cachea el panel admin ni las respuestas de Supabase.
- `admin.html` y `listo.html` se sirven con `noindex`.

## Autoría

Desarrollado por [Veronica L. Franceschini] ([@VFranceschini-Dev](https://github.com/VFranceschini-Dev)) bajo la marca [Aditron Tech](https://aditron.com.ar).
