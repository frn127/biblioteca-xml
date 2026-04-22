<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8" doctype-system="about:legacy-compat"/>

  <!-- ============================================================
       PLANTILLA RAÍZ — genera el documento HTML completo
  ============================================================ -->
  <xsl:template match="/">
    <html lang="es">
      <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>Biblioteca XML — Inventario de Libros</title>

        <!-- Google Fonts -->
        <link rel="preconnect" href="https://fonts.googleapis.com"/>
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous"/>
        <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,700;0,900;1,400&amp;family=Lato:wght@300;400;700&amp;display=swap" rel="stylesheet"/>

        <style>
          /* ── Reset y variables ── */
          *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

          :root {
            --ink:        #1a1008;
            --paper:      #faf6ef;
            --cream:      #f0e9db;
            --gold:       #b8860b;
            --gold-light: #d4a833;
            --rust:       #8b3a2a;
            --shadow:     rgba(26,16,8,.15);
            --font-title: 'Playfair Display', Georgia, serif;
            --font-body:  'Lato', 'Helvetica Neue', sans-serif;
          }

          html { scroll-behavior: smooth; }

          body {
            background-color: var(--paper);
            background-image:
              radial-gradient(ellipse at 20% 10%, rgba(184,134,11,.07) 0%, transparent 60%),
              radial-gradient(ellipse at 80% 90%, rgba(139,58,42,.06) 0%, transparent 55%);
            color: var(--ink);
            font-family: var(--font-body);
            font-weight: 300;
            line-height: 1.7;
            min-height: 100vh;
          }

          /* ── Cabecera ── */
          header {
            background: linear-gradient(135deg, var(--ink) 0%, #3a2010 100%);
            color: var(--cream);
            padding: 3.5rem 2rem 2.5rem;
            text-align: center;
            position: relative;
            overflow: hidden;
          }
          header::before {
            content: '';
            position: absolute; inset: 0;
            background-image: repeating-linear-gradient(
              45deg,
              transparent,
              transparent 30px,
              rgba(255,255,255,.018) 30px,
              rgba(255,255,255,.018) 31px
            );
          }
          header .subtitle {
            font-family: var(--font-body);
            font-size: .75rem;
            letter-spacing: .35em;
            text-transform: uppercase;
            color: var(--gold-light);
            margin-bottom: .8rem;
          }
          header h1 {
            font-family: var(--font-title);
            font-size: clamp(2rem, 5vw, 3.6rem);
            font-weight: 900;
            line-height: 1.1;
            letter-spacing: -.01em;
          }
          header h1 em {
            font-style: italic;
            color: var(--gold-light);
          }
          header p {
            margin-top: .8rem;
            font-size: .9rem;
            opacity: .65;
          }
          .header-rule {
            width: 60px; height: 3px;
            background: var(--gold);
            margin: 1.4rem auto 0;
            border-radius: 2px;
          }

          /* ── Contenedor principal ── */
          main {
            max-width: 960px;
            margin: 0 auto;
            padding: 3rem 1.5rem 5rem;
          }

          /* ── Sección títulos ── */
          .section-label {
            font-family: var(--font-body);
            font-size: .7rem;
            letter-spacing: .3em;
            text-transform: uppercase;
            color: var(--gold);
            margin-bottom: .4rem;
          }
          .section-title {
            font-family: var(--font-title);
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 1.6rem;
            padding-bottom: .7rem;
            border-bottom: 2px solid var(--cream);
          }

          /* ── Tabla índice ── */
          .tabla-wrapper {
            overflow-x: auto;
            margin-bottom: 4rem;
            border-radius: 8px;
            box-shadow: 0 4px 24px var(--shadow);
          }
          table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
            font-size: .95rem;
          }
          thead tr {
            background: linear-gradient(90deg, var(--ink) 0%, #2e1a0e 100%);
            color: var(--cream);
          }
          thead th {
            padding: 1rem 1.4rem;
            text-align: left;
            font-family: var(--font-body);
            font-weight: 700;
            font-size: .75rem;
            letter-spacing: .18em;
            text-transform: uppercase;
          }
          tbody tr {
            border-bottom: 1px solid var(--cream);
            transition: background .18s;
          }
          tbody tr:last-child { border-bottom: none; }
          tbody tr:hover { background: #fdf8f2; }
          tbody td {
            padding: .9rem 1.4rem;
            vertical-align: middle;
          }
          td.num {
            color: var(--gold);
            font-weight: 700;
            font-size: .8rem;
            width: 3rem;
            text-align: center;
          }
          td.titulo-cell a {
            font-family: var(--font-title);
            font-size: 1.05rem;
            font-weight: 700;
            color: var(--rust);
            text-decoration: none;
            transition: color .18s;
          }
          td.titulo-cell a:hover { color: var(--gold); }
          td.autor-cell {
            color: #5a4030;
            font-size: .9rem;
          }

          /* ── Fichas detalladas ── */
          .ficha {
            background: #fff;
            border-left: 5px solid var(--gold);
            border-radius: 0 10px 10px 0;
            padding: 2rem 2.2rem;
            margin-bottom: 2.2rem;
            box-shadow: 0 3px 20px var(--shadow);
            transition: transform .22s, box-shadow .22s;
            scroll-margin-top: 80px;
          }
          .ficha:hover {
            transform: translateX(4px);
            box-shadow: 0 6px 32px rgba(26,16,8,.2);
          }
          .ficha-header {
            display: flex;
            align-items: flex-start;
            gap: 1.2rem;
            margin-bottom: 1.1rem;
          }
          .ficha-numero {
            flex-shrink: 0;
            width: 2.8rem; height: 2.8rem;
            background: var(--gold);
            color: #fff;
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-family: var(--font-title);
            font-weight: 900;
            font-size: 1rem;
          }
          .ficha-titulo {
            font-family: var(--font-title);
            font-size: 1.55rem;
            font-weight: 700;
            color: var(--ink);
            line-height: 1.2;
          }
          .ficha-autor {
            font-size: .88rem;
            color: var(--rust);
            font-weight: 700;
            letter-spacing: .04em;
            margin-top: .25rem;
          }
          .ficha-meta {
            display: flex;
            flex-wrap: wrap;
            gap: .5rem 1.4rem;
            margin-bottom: 1rem;
            padding: .8rem 1rem;
            background: var(--cream);
            border-radius: 6px;
            font-size: .82rem;
          }
          .ficha-meta span { display: flex; align-items: center; gap: .3rem; }
          .ficha-meta strong { color: var(--ink); }
          .ficha-meta .label {
            font-size: .7rem;
            letter-spacing: .12em;
            text-transform: uppercase;
            color: #907060;
          }
          .ficha-sinopsis {
            font-size: .93rem;
            color: #3e2d20;
            line-height: 1.75;
          }
          .ficha-sinopsis::first-letter {
            font-family: var(--font-title);
            font-size: 2.6em;
            font-weight: 900;
            float: left;
            line-height: .85;
            margin: .05em .12em 0 0;
            color: var(--gold);
          }

          /* ── Volver arriba ── */
          .back-top {
            display: inline-block;
            margin-top: .8rem;
            font-size: .75rem;
            letter-spacing: .12em;
            text-transform: uppercase;
            color: var(--gold);
            text-decoration: none;
            font-weight: 700;
          }
          .back-top:hover { color: var(--rust); }

          /* ── Footer ── */
          footer {
            text-align: center;
            padding: 1.5rem;
            font-size: .78rem;
            color: #907060;
            border-top: 1px solid var(--cream);
          }

          /* ── Responsive ── */
          @media (max-width: 600px) {
            .ficha-meta { flex-direction: column; gap: .4rem; }
            td.num { display: none; }
          }
        </style>
      </head>

      <body>

        <!-- CABECERA -->
        <header>
          <p class="subtitle">Inventario Digital</p>
          <h1>Mi <em>Biblioteca</em></h1>
          <p>Catálogo generado con XML + XSLT</p>
          <div class="header-rule"></div>
        </header>

        <main>

          <!-- ══════════════════════════════════════════
               SECCIÓN 1 — TABLA ÍNDICE (título + autor)
          ══════════════════════════════════════════ -->
          <p class="section-label">Índice general</p>
          <h2 class="section-title">Catálogo de libros</h2>

          <div class="tabla-wrapper" id="inicio">
            <table>
              <thead>
                <tr>
                  <th>#</th>
                  <th>Título</th>
                  <th>Autor</th>
                </tr>
              </thead>
              <tbody>
                <!-- Iteramos sobre cada libro para generar una fila -->
                <xsl:for-each select="biblioteca/libro">
                  <tr>
                    <!-- Número de posición -->
                    <td class="num">
                      <xsl:value-of select="position()"/>
                    </td>

                    <!-- Título como enlace ancla usando el atributo id del libro -->
                    <td class="titulo-cell">
                      <a href="#{@id}">
                        <xsl:value-of select="titulo"/>
                      </a>
                    </td>

                    <!-- Autor -->
                    <td class="autor-cell">
                      <xsl:value-of select="autor"/>
                    </td>
                  </tr>
                </xsl:for-each>
              </tbody>
            </table>
          </div>

          <!-- ══════════════════════════════════════════
               SECCIÓN 2 — FICHAS DETALLADAS
          ══════════════════════════════════════════ -->
          <p class="section-label">Información completa</p>
          <h2 class="section-title">Fichas de los libros</h2>

          <!-- Aplicamos la plantilla "ficha" a cada libro -->
          <xsl:apply-templates select="biblioteca/libro"/>

        </main>

        <footer>
          Biblioteca XML · Práctica 1.º ASIR · Generado con XSLT 1.0
        </footer>

      </body>
    </html>
  </xsl:template>


  <!-- ============================================================
       PLANTILLA FICHA — se aplica a cada elemento <libro>
  ============================================================ -->
  <xsl:template match="libro">
    <!-- El id del div es el atributo id del XML, leído con {@id} -->
    <div class="ficha" id="{@id}">

      <div class="ficha-header">
        <!-- Círculo numerado -->
        <div class="ficha-numero">
          <xsl:value-of select="position()"/>
        </div>
        <div>
          <div class="ficha-titulo">
            <xsl:value-of select="titulo"/>
          </div>
          <div class="ficha-autor">
            <xsl:value-of select="autor"/>
          </div>
        </div>
      </div>

      <!-- Metadatos: año y páginas -->
      <div class="ficha-meta">
        <span>
          <span class="label">Año</span>
          <strong><xsl:value-of select="anio"/></strong>
        </span>
        <span>
          <span class="label">Páginas</span>
          <strong><xsl:value-of select="paginas"/></strong>
        </span>
        <span>
          <span class="label">ID</span>
          <strong><xsl:value-of select="@id"/></strong>
        </span>
      </div>

      <!-- Sinopsis -->
      <p class="ficha-sinopsis">
        <xsl:value-of select="normalize-space(sinopsis)"/>
      </p>

      <!-- Enlace de vuelta al índice -->
      <a class="back-top" href="#inicio">↑ Volver al índice</a>

    </div>
  </xsl:template>

</xsl:stylesheet>
