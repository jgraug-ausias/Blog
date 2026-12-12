# Blog de prueba con RSS y Atom

Blog estático publicado en GitHub Pages con dos feeds de suscripción:

- Web: https://jgraug-ausias.github.io/Blog/
- RSS 2.0: https://jgraug-ausias.github.io/Blog/rss.xml
- Atom 1.0: https://jgraug-ausias.github.io/Blog/atom.xml

## Estructura

| Archivo | Para qué sirve |
|---|---|
| `index.html` | La página del blog con los posts |
| `rss.xml` | Feed en formato RSS 2.0 |
| `atom.xml` | Feed en formato Atom 1.0 |
| `feed.xsl` | Muestra los feeds como página legible en el navegador (los lectores lo ignoran) |

## Cómo añadir una entrada nueva

Cada post se escribe en **tres sitios**: la página, el feed RSS y el feed Atom. En los tres, la entrada nueva va **arriba del todo** (la más reciente primero).

Antes de empezar, decide dos cosas:

- **Un identificador** para el post, por ejemplo `cuarto-post`. Se usa como `id` en el HTML y como ancla en los enlaces (`#cuarto-post`).
- **Un número de entrada** que no hayas usado nunca, por ejemplo `4`. Se usa en el `guid` de RSS y en el `id` de Atom.

### 1. Añadir el post en `index.html`

Pega el artículo encima del más reciente:

```html
<article id="cuarto-post">
  <h2>Cuarto post</h2>
  <time datetime="2026-12-15">15 dic 2026</time>
  <p>Contenido del post.</p>
</article>
```

### 2. Añadir la entrada en `rss.xml`

Pega el `<item>` justo después de la línea `<atom:link ... rel="self" .../>`:

```xml
<item>
  <title>Cuarto post</title>
  <link>https://jgraug-ausias.github.io/Blog/#cuarto-post</link>
  <guid isPermaLink="false">blog-prueba-4</guid>
  <pubDate>Tue, 15 Dec 2026 10:00:00 +0100</pubDate>
  <description>Contenido del post.</description>
</item>
```

Y actualiza la fecha del canal con la misma fecha:

```xml
<lastBuildDate>Tue, 15 Dec 2026 10:00:00 +0100</lastBuildDate>
```

### 3. Añadir la entrada en `atom.xml`

Pega el `<entry>` justo después de `</author>`:

```xml
<entry>
  <title>Cuarto post</title>
  <id>tag:jgraug-ausias.github.io,2026:blog-prueba-4</id>
  <link href="https://jgraug-ausias.github.io/Blog/#cuarto-post"/>
  <published>2026-12-15T10:00:00+01:00</published>
  <updated>2026-12-15T10:00:00+01:00</updated>
  <summary>Contenido del post.</summary>
</entry>
```

Y actualiza la fecha del feed (el `<updated>` que está arriba, fuera de las entradas):

```xml
<updated>2026-12-15T10:00:00+01:00</updated>
```

### 4. Comprobar que todo es válido

Pega la URL de cada feed en el validador del W3C: https://validator.w3.org/feed/

### 5. Publicar

```bash
git add index.html rss.xml atom.xml
git commit -m "Nuevo post: Cuarto post"
git push
```

GitHub Pages se actualiza solo en uno o dos minutos. Los lectores de feeds tardan más: cada uno revisa el feed cada cierto tiempo (de minutos a horas).

## Formato de las fechas

Los dos feeds usan formatos distintos. Si se mezclan, el feed deja de ser válido.

| Feed | Formato | Ejemplo |
|---|---|---|
| RSS | RFC 822 (día y mes en inglés) | `Tue, 15 Dec 2026 10:00:00 +0100` |
| Atom | RFC 3339 | `2026-12-15T10:00:00+01:00` |

Días: `Mon Tue Wed Thu Fri Sat Sun`
Meses: `Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec`

## HTML dentro del contenido

Si el texto del post lleva etiquetas HTML (negritas, enlaces...):

- **RSS:** envuélvelo en `CDATA`.
  ```xml
  <description><![CDATA[Texto con <strong>negrita</strong>.]]></description>
  ```
- **Atom:** usa `content type="html"` y escapa los símbolos (`<` → `&lt;`, `>` → `&gt;`, `&` → `&amp;`).
  ```xml
  <content type="html">Texto con &lt;strong&gt;negrita&lt;/strong&gt;.</content>
  ```

## Editar un post ya publicado

- **RSS:** cambia el texto y actualiza `lastBuildDate`. No toques `pubDate` ni `guid`.
- **Atom:** cambia el texto y actualiza el `<updated>` de esa entrada y el del feed. No toques `published` ni `id`.

## Reglas que no hay que romper

- **Nunca cambies un `guid` o un `id` ya publicado.** Los lectores los usan para saber qué entradas ya han mostrado; si cambian, el post sale duplicado.
- **Nunca reutilices un número de entrada**, aunque borres el post.
- **Usa rutas relativas** en `index.html` (`rss.xml`, no `/rss.xml`). Con la barra delante apuntan a `jgraug-ausias.github.io/` en vez de a `/Blog/` y se rompen.
