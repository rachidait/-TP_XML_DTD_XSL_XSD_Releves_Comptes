<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html>
      <head><title>Relevé de Compte</title></head>
      <body style="font-family:Arial; text-align:center;">
        <h2 style="color:#007BFF;">Relevé de Compte Bancaire</h2>
        <p><b>RIB :</b> <xsl:value-of select="releve/@RIB"/></p>
        <p><b>Date Relevé :</b> <xsl:value-of select="releve/dateReleve"/></p>
        <p><b>Solde :</b> <xsl:value-of select="releve/solde"/> DH</p>
        <p><b>Période :</b> <xsl:value-of select="releve/operations/@dateDebut"/> au <xsl:value-of select="releve/operations/@dateFin"/></p>
        
        <table border="1" cellpadding="8" cellspacing="0" align="center">
          <tr style="background:#007BFF; color:white;">
            <th>Date</th><th>Type</th><th>Description</th><th>Montant</th>
          </tr>
          <xsl:for-each select="releve/operations/operation">
            <tr>
              <td><xsl:value-of select="@date"/></td>
              <td><xsl:value-of select="@type"/></td>
              <td><xsl:value-of select="@description"/></td>
              <td><xsl:value-of select="@montant"/> DH</td>
            </tr>
          </xsl:for-each>
        </table><br/>
        
        <h3>Total CREDIT : <xsl:value-of select="sum(releve/operations/operation[@type='CREDIT']/@montant)"/> DH</h3>
        <h3>Total DEBIT : <xsl:value-of select="sum(releve/operations/operation[@type='DEBIT']/@montant)"/> DH</h3>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>