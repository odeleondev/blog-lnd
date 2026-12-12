<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  <xsl:variable name="meses" select="'Enero     Febrero   Marzo     Abril     Mayo      Junio     Julio     Agosto    SeptiembreOctubre   Noviembre Diciembre '"/>
  <xsl:template match="/blog">
    <html>
      <head>
        <meta charset="UTF-8"/>
        <title><xsl:value-of select="titulo"/></title>
        <style>
          body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            color: #222;
            background-color: #333;
            background-image: url('<xsl:value-of select="fondo"/>');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
          }
          #contenedor {
          width: 700px;
          margin: 30px auto;
          padding: 20px 35px;
          background-color: rgba(255, 255, 255, 0.6);
          backdrop-filter: blur(10px);
          -webkit-backdrop-filter: blur(10px);
          border-radius: 6px;
          }
          h1 {
            text-align: center;
            font-size: 42px;
            margin-bottom: 5px;
            color: #b30000;
          }
          .subtitulo {
            text-align: center;
            color: #666;
            font-style: italic;
            margin-top: 0;
            padding-bottom: 20px;
            border-bottom: 3px solid #b30000;
          }
          .entrada { padding: 25px 0; border-bottom: 1px solid #ccc; }
          .entrada h2 { margin: 5px 0; font-size: 26px; }
          .categoria {
            background-color: #b30000;
            color: white;
            padding: 2px 8px;
            font-size: 12px;
            border-radius: 3px;
          }
          .clásico   { background-color: #1a5fb4; }
          .todoterreno { background-color: #2e8b57; }
          .deportivo   { background-color: #b30000; }
          .resumen { font-weight: bold; }
          table { border-collapse: collapse; width: 100%; margin: 15px 0; font-size: 14px; }
          th { background-color: #b30000; text-align: center; padding: 5px 8px; border: 1px solid #000; }
          td { padding: 5px 8px; border: 1px solid #000; text-align: center; }
          #pie { text-align: center; color: #777; font-size: 13px; padding-top: 15px;
          }
          .imagen {
          text-align: center;
          }
          .imagen img {
          display: block;
          max-width: 85%;
          max-height: 1000px;
          width: auto;
          height: auto;
          object-fit: contain;
          margin: 15px auto;
          border-radius: 4px;
          }
        </style>
      </head>
      <body>
        <div id="contenedor">
          <h1><xsl:value-of select="titulo"/></h1>
          <p class="subtitulo"><xsl:value-of select="subtitulo"/></p>
          <xsl:for-each select="entradas/entrada">
            <div class="entrada">
              <span>
                <xsl:attribute name="class">
                  <xsl:text>categoria </xsl:text>
                  <xsl:choose>
                    <xsl:when test="categoria = 'Clásico'">clásico</xsl:when>
                    <xsl:when test="categoria = 'Todoterreno'">todoterreno</xsl:when>
                    <xsl:when test="categoria = 'Deportivo'">deportivo</xsl:when>
                    <xsl:otherwise>otra</xsl:otherwise>
                  </xsl:choose>
                </xsl:attribute>
                <xsl:value-of select="categoria"/>
              </span>
              <h2><xsl:value-of select="titulo"/></h2>
              <p class="resumen"><xsl:value-of select="resumen"/></p>
              <xsl:for-each select="contenido/nota">
                <p><xsl:value-of select="."/></p>
              </xsl:for-each>
              <table>
                <tr>
                  <th>Año</th>
                  <th>Motor</th>
                  <th>Potencia</th>
                  <th>0-100 km/h</th>
                  <th>Peso</th>
                  <th>Tracción</th>
                  <th>Precio</th>
                </tr>
                <tr>
                  <td><xsl:value-of select="ficha/anio"/></td>
                  <td><xsl:value-of select="ficha/motor"/></td>
                  <td><xsl:value-of select="ficha/potencia"/> CV</td>
                  <td><xsl:value-of select="ficha/aceleracion"/> s</td>
                  <td><xsl:value-of select="ficha/peso"/> kg</td>
                  <td><xsl:value-of select="ficha/traccion"/></td>
                  <td><xsl:value-of select="ficha/precio"/> €</td>
                </tr>
              </table>
              <p class="imagen">
                <img>
                  <xsl:attribute name="src">
                    <xsl:value-of select="img"/>
                  </xsl:attribute>
                  <xsl:attribute name="alt">
                    <xsl:value-of select="titulo"/>
                  </xsl:attribute>
                </img>
              </p>
            </div>
          </xsl:for-each>
          <div id="pie">
            <p>Blog de <xsl:value-of select="autor"/></p>
          </div>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
