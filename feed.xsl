<?xml version="1.0" encoding="UTF-8"?>
<!-- Hoja XSLT opcional: hace que el navegador muestre los feeds como una página legible
     en vez de XML en bruto. Funciona tanto para RSS 2.0 como para Atom 1.0. -->
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:atom="http://www.w3.org/2005/Atom">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <html lang="es">
      <head>
        <meta charset="UTF-8"/>
        <title>Feed: <xsl:value-of select="rss/channel/title | atom:feed/atom:title"/></title>
        <style>
          body { font-family: system-ui, sans-serif; max-width: 640px; margin: 3rem auto; padding: 0 1rem; line-height: 1.6; color: #222; }
          .aviso { background: #fff7ed; border: 1px solid #fdba74; padding: .75rem 1rem; border-radius: 6px; }
          a { color: #c2410c; }
          .item { border-bottom: 1px solid #eee; padding: 1rem 0; }
          .fecha { color: #777; font-size: .9rem; }
        </style>
      </head>
      <body>
        <p class="aviso">
          Esto es un feed <strong><xsl:choose>
            <xsl:when test="rss">RSS 2.0</xsl:when>
            <xsl:otherwise>Atom 1.0</xsl:otherwise>
          </xsl:choose></strong>. Copia la URL de esta página en tu lector para suscribirte.
        </p>
        <xsl:apply-templates select="rss/channel | atom:feed"/>
      </body>
    </html>
  </xsl:template>

  <!-- RSS -->
  <xsl:template match="channel">
    <h1><xsl:value-of select="title"/></h1>
    <p><xsl:value-of select="description"/></p>
    <xsl:for-each select="item">
      <div class="item">
        <h2><a href="{link}"><xsl:value-of select="title"/></a></h2>
        <div class="fecha"><xsl:value-of select="pubDate"/></div>
        <p><xsl:value-of select="description" disable-output-escaping="yes"/></p>
      </div>
    </xsl:for-each>
  </xsl:template>

  <!-- Atom -->
  <xsl:template match="atom:feed">
    <h1><xsl:value-of select="atom:title"/></h1>
    <p><xsl:value-of select="atom:subtitle"/></p>
    <xsl:for-each select="atom:entry">
      <div class="item">
        <h2><a href="{atom:link/@href}"><xsl:value-of select="atom:title"/></a></h2>
        <div class="fecha"><xsl:value-of select="atom:updated"/></div>
        <p><xsl:value-of select="atom:summary | atom:content" disable-output-escaping="yes"/></p>
      </div>
    </xsl:for-each>
  </xsl:template>
</xsl:stylesheet>
