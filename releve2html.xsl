<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <!-- format français des nombres : 79 000,00 -->
  <xsl:decimal-format name="fr" decimal-separator="," grouping-separator="&#160;"/>

  <xsl:template match="/releve">
    <html>
      <head>
        <meta charset="UTF-8"/>
        <title>Relevé de compte</title>
        <style>
          body  { font-family: Georgia, "Times New Roman", serif; background: #faf8f3; color: #2b2b2b; margin: 0; padding: 40px; }
          .page { max-width: 860px; margin: 0 auto; background: #fff; border: 1px solid #ddd6c8; padding: 36px 44px; }
          h1    { margin: 0 0 4px; font-size: 30px; letter-spacing: .5px; }
          .rib  { font-family: Consolas, "Courier New", monospace; color: #555; }
          dl    { display: grid; grid-template-columns: 170px 1fr; gap: 6px 12px; margin: 22px 0; }
          dt    { color: #777; }
          dd    { margin: 0; font-weight: bold; }
          table { width: 100%; border-collapse: collapse; margin-top: 10px; }
          th    { text-align: left; padding: 10px 8px; border-bottom: 3px double #2b2b2b; font-size: 14px; }
          td    { padding: 10px 8px; border-bottom: 1px solid #e6e0d3; }
          .num  { text-align: right; font-family: Consolas, "Courier New", monospace; white-space: nowrap; }
          .debit  { color: #9b2c2c; }
          .credit { color: #276749; }
          tr.total td { border-top: 2px solid #2b2b2b; border-bottom: none; font-weight: bold; padding-top: 14px; }
          .net  { margin-top: 18px; text-align: right; font-size: 15px; }
        </style>
      </head>
      <body>
        <div class="page">
          <h1>Relevé de compte</h1>
          <div class="rib">
            RIB :
            <xsl:value-of select="concat(substring(@RIB,1,4),' ',substring(@RIB,5,4),' ',substring(@RIB,9,4),' ',
                                         substring(@RIB,13,4),' ',substring(@RIB,17,4),' ',substring(@RIB,21,4))"/>
          </div>

          <dl>
            <dt>Date du relevé</dt>
            <dd><xsl:value-of select="dateReleve"/></dd>
            <dt>Solde</dt>
            <dd><xsl:value-of select="format-number(solde, '#&#160;##0,00', 'fr')"/> MAD</dd>
            <dt>Période</dt>
            <dd>du <xsl:value-of select="operations/@dateDebut"/> au <xsl:value-of select="operations/@dateFin"/></dd>
          </dl>

          <table>
            <tr>
              <th>Date</th>
              <th>Description</th>
              <th class="num">Débit (MAD)</th>
              <th class="num">Crédit (MAD)</th>
            </tr>
            <xsl:apply-templates select="operations/operation"/>
            <tr class="total">
              <td colspan="2">Totaux</td>
              <td class="num debit">
                <xsl:value-of select="format-number(sum(operations/operation[@type='DEBIT']/@montant), '#&#160;##0,00', 'fr')"/>
              </td>
              <td class="num credit">
                <xsl:value-of select="format-number(sum(operations/operation[@type='CREDIT']/@montant), '#&#160;##0,00', 'fr')"/>
              </td>
            </tr>
          </table>

          <p class="net">
            <xsl:value-of select="count(operations/operation[@type='DEBIT'])"/> opération(s) de débit,
            <xsl:value-of select="count(operations/operation[@type='CREDIT'])"/> opération(s) de crédit.
            Mouvement net :
            <b>
              <xsl:value-of select="format-number(sum(operations/operation[@type='CREDIT']/@montant)
                                                - sum(operations/operation[@type='DEBIT']/@montant), '#&#160;##0,00', 'fr')"/> MAD
            </b>
          </p>
        </div>
      </body>
    </html>
  </xsl:template>

  <!-- une ligne par opération : le montant va dans la colonne débit ou crédit -->
  <xsl:template match="operation">
    <tr>
      <td><xsl:value-of select="@date"/></td>
      <td><xsl:value-of select="@description"/></td>
      <td class="num debit">
        <xsl:if test="@type = 'DEBIT'"><xsl:value-of select="format-number(@montant, '#&#160;##0,00', 'fr')"/></xsl:if>
      </td>
      <td class="num credit">
        <xsl:if test="@type = 'CREDIT'"><xsl:value-of select="format-number(@montant, '#&#160;##0,00', 'fr')"/></xsl:if>
      </td>
    </tr>
  </xsl:template>

</xsl:stylesheet>
