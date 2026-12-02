<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <!-- nombres de los meses, cada uno rellenado hasta 10 letras para poder cortarlos -->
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

          /* caja del medio */
          #contenedor {
            width: 700px;
            margin: 30px auto;
            padding: 20px 35px;
            background-color: white;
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
          .fecha { color: #888; font-size: 13px; }
          .categoria {
            background-color: #b30000;
            color: white;
            padding: 2px 8px;
            font-size: 12px;
            border-radius: 3px;
          }
          .resumen { font-weight: bold; }

          table { border-collapse: collapse; width: 100%; margin: 15px 0; font-size: 14px; }
          th { background-color: #eee; text-align: left; padding: 5px 8px; border: 1px solid #ccc; }
          td { padding: 5px 8px; border: 1px solid #ccc; }

          .etiquetas { font-size: 13px; color: #b30000; }

          #pie { text-align: center; color: #777; font-size: 13px; padding-top: 15px; }
        </style>
      </head>

      <body>
        <div id="contenedor">

          <h1><xsl:value-of select="titulo"/></h1>
          <p class="subtitulo"><xsl:value-of select="subtitulo"/></p>

          <!-- entradas, la más nueva primero -->
          <xsl:for-each select="entradas/entrada">
            <xsl:sort select="fecha" order="descending"/>

            <div class="entrada">
              <span class="categoria"><xsl:value-of select="categoria"/></span>
              <span class="fecha">
                <xsl:text> </xsl:text>
                <xsl:value-of select="number(substring(fecha, 9, 2))"/>
                <xsl:text> de </xsl:text>
                <xsl:variable name="mes" select="number(substring(fecha, 6, 2))"/>
                <xsl:value-of select="normalize-space(substring($meses, ($mes - 1) * 10 + 1, 10))"/>
                <xsl:text> de </xsl:text>
                <xsl:value-of select="substring(fecha, 1, 4)"/>
              </span>

              <h2><xsl:value-of select="titulo"/></h2>
              <p class="resumen"><xsl:value-of select="resumen"/></p>

              <xsl:for-each select="contenido/p">
                <p><xsl:value-of select="."/></p>
              </xsl:for-each>

              <!-- tabla con los datos del coche -->
              <table>
                <tr>
                  <th>Año</th>
                  <th>Motor</th>
                  <th>Potencia</th>
                  <th>0-100 km/h</th>
                  <th>Peso</th>
                  <th>Tracción</th>
                </tr>
                <tr>
                  <td><xsl:value-of select="ficha/anio"/></td>
                  <td><xsl:value-of select="ficha/motor"/></td>
                  <td><xsl:value-of select="ficha/potencia"/> CV</td>
                  <td><xsl:value-of select="ficha/aceleracion"/> s</td>
                  <td><xsl:value-of select="ficha/peso"/> kg</td>
                  <td><xsl:value-of select="ficha/traccion"/></td>
                </tr>
              </table>

              <p class="etiquetas">
                <xsl:for-each select="etiquetas/etiqueta">
                  <xsl:text>#</xsl:text><xsl:value-of select="."/>
                  <xsl:text> </xsl:text>
                </xsl:for-each>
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
