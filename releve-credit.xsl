<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  <xsl:decimal-format name="fr" decimal-separator="," grouping-separator="&#160;"/>

  <xsl:template match="/releve">
    <html>
      <head>
        <meta charset="UTF-8"/>
        <title>Crédits du relevé</title>
        <style>
          body  { font-family: Georgia, "Times New Roman", serif; background: #faf8f3; color: #2b2b2b; margin: 0; padding: 40px; }
          .page { max-width: 760px; margin: 0 auto; background: #fff; border: 1px solid #ddd6c8; border-top: 6px solid #276749; padding: 30px 40px; }
          h1    { margin: 0 0 6px; font-size: 28px; color: #276749; }
          p.info { margin: 0 0 22px; color: #666; font-family: Consolas, "Courier New", monospace; }
          .liste { list-style: none; margin: 0; padding: 0; }
          .liste li { display: flex; justify-content: space-between; padding: 14px 4px; border-bottom: 1px solid #e6e0d3; }
          .date { color: #777; font-family: Consolas, "Courier New", monospace; margin-right: 18px; }
          .montant { font-family: Consolas, "Courier New", monospace; color: #276749; font-weight: bold; }
          .total { display: flex; justify-content: space-between; padding: 16px 4px 0; font-size: 18px; font-weight: bold; }
        </style>
      </head>
      <body>
        <div class="page">
          <h1>Opérations de crédit</h1>
          <p class="info">
            Compte <xsl:value-of select="@RIB"/> |
            du <xsl:value-of select="operations/@dateDebut"/> au <xsl:value-of select="operations/@dateFin"/>
          </p>
          <ul class="liste">
            <!-- seulement les opérations de type CREDIT -->
            <xsl:apply-templates select="operations/operation[@type='CREDIT']"/>
          </ul>
          <div class="total">
            <span>Total des crédits (<xsl:value-of select="count(operations/operation[@type='CREDIT'])"/>)</span>
            <span class="montant">
              <xsl:value-of select="format-number(sum(operations/operation[@type='CREDIT']/@montant), '#&#160;##0,00', 'fr')"/> MAD
            </span>
          </div>
        </div>
      </body>
    </html>
  </xsl:template>

  <xsl:template match="operation">
    <li>
      <span><span class="date"><xsl:value-of select="@date"/></span><xsl:value-of select="@description"/></span>
      <span class="montant">+ <xsl:value-of select="format-number(@montant, '#&#160;##0,00', 'fr')"/></span>
    </li>
  </xsl:template>

</xsl:stylesheet>
