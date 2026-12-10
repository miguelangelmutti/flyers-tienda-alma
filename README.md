# Armador de Flyers — Tienda Alma

Web app para armar los flyers de Alma Boutique de Limpieza: **Lista de Precios** y **Combos**. Elegís los productos de una lista, el flyer se actualiza en vivo y lo exportás como PNG o PDF listo para imprimir o compartir.

## Características

### Pestaña "Lista de precios"

- **Lee los productos de un CSV** (`app/productos.csv`), editable con Excel.
- **Búsqueda** sin importar tildes ni mayúsculas (`jabon manos 1lt`).
- **Agregar / quitar productos** del flyer con un clic; "Marcar visibles" agrega todos los resultados de la búsqueda.
- **Editar nombre y precio solo en el flyer**: hacé clic sobre el nombre o el precio en la lista. El CSV no se modifica; si borrás el valor, vuelve al original. Lo editado se marca en naranja.
- **Mensajes promocionales** (hasta 4) entre el título y la lista, por ejemplo "10% de descuento pagando en efectivo". Se agregan, editan, reordenan y quitan desde "Mensajes del flyer"; los porcentajes se resaltan solos.
- **Diseño que se ajusta solo**: una tabla grande con pocos productos, dos columnas cuando son muchos, y aviso si ya no entran en una hoja (~40).
- **Exportar** a PNG en alta resolución o a PDF (A4) desde el diálogo de impresión.
- **Recuerda** la selección y las ediciones en el navegador (localStorage).

### Pestaña "Combos"

- **De 1 a 6 combos por flyer**; el diseño se acomoda solo (tarjeta grande, tarjetas apiladas o grilla de 2 columnas).
- **Productos del CSV con cantidad**: buscador con sugerencias (↑ ↓ Enter). También se pueden agregar líneas de **texto libre** (no suman al precio).
- **Precio automático**: suma de los productos (usando los precios editados en la lista) menos el **% de descuento** del combo, redondeado a $100. En el flyer se muestra "Antes $X" tachado y el badge "-N%".
- **Imagen**: subí una foto del combo (se comprime y se guarda en el navegador) o elegí una de las ilustraciones de Alma.
- **Editar el nombre de cada producto solo en ese combo** (clic sobre el nombre; si lo borrás, vuelve al original). Por defecto usa el nombre de la lista, con sus ediciones.
- Título editable, reordenar (↑) y eliminar combos.
- Los **mensajes del flyer** son independientes en cada pestaña.

## Uso

Requisito: Python 3 (solo para servir los archivos localmente) y un navegador moderno.

1. Doble clic en **`app/iniciar.bat`** → se abre `http://localhost:8765`.
2. Elegí los productos, ajustá nombres/precios si hace falta.
3. **Descargar PNG** o **Imprimir / PDF** → "Guardar como PDF".
4. Para apagarla, cerrá la ventana de consola.

Sin Windows / sin el `.bat`:

```bash
cd app
python -m http.server 8765
# abrir http://localhost:8765
```

> Abrir `index.html` con doble clic no permite leer el CSV (restricción del navegador con `file://`). En ese caso usá el botón **"Abrir CSV…"**.

Las tipografías (Google Fonts) y el exportador de PNG (html2canvas, cdnjs) se cargan desde internet.

## Formato del CSV

`app/productos.csv` — UTF-8, separado por `;` (también acepta `,`):

```csv
nombre de producto;precio
Jabon Ropa Premium 1lt;2600
Suavizante 1lt;2300
```

- Las columnas se detectan por nombre (las que contienen "nombre" y "precio").
- El precio acepta `2600`, `2.600`, `2.600,00` o `$2.600`.
- Precio `0` o vacío → la celda del flyer queda en blanco.
- Los asteriscos de los nombres (`Perfumina 1lt *Floral*`) se ocultan en el flyer.

Los productos aparecen en el flyer en el mismo orden que en el CSV.

## Estructura

```
.
├── app/                      Web app
│   ├── index.html            App completa (HTML + CSS + JS, sin build)
│   ├── productos.csv         Lista de productos y precios
│   ├── iniciar.bat           Lanzador para Windows
│   └── img/                  Logo, QR, íconos e ilustraciones
└── fuente/
    ├── lista_precios.html    Flyer estático original (1 L / ½ L / ¼ L, precios en blanco)
    └── img/
```

### Personalizar

- **Datos de contacto, horario, dirección**: en `app/index.html`, dentro de `<div class="content">`.
- **Colores**: variables CSS en `:root` (`--pink`, `--coral`, `--yellow`, `--peach`, `--salmon`).
- **Puerto**: `iniciar.bat` (8765 por defecto).
