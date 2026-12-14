<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <!-- clé pour regrouper les mandats par date (méthode de Muenchian) -->
  <xsl:key name="parDate" match="mandat" use="@date"/>

  <xsl:template match="/rapport">
    <html>
      <head>
        <meta charset="UTF-8"/>
        <title>Suivi des mandats</title>
        <style>
          body   { font-family: "Segoe UI", Roboto, Arial, sans-serif; background: #f4f1ea; color: #222; margin: 0; }
          header { background: #0f766e; color: #fff; padding: 28px 40px; }
          h1     { margin: 0; font-size: 32px; font-weight: 600; }
          header p { margin: 6px 0 0; opacity: .85; }
          main   { max-width: 980px; margin: 24px auto; padding: 0 20px; }
          section { background: #fff; border-radius: 10px; box-shadow: 0 1px 4px rgba(0,0,0,.15); margin-bottom: 22px; overflow: hidden; }
          h2     { margin: 0; padding: 14px 20px; background: #e1f0ee; color: #0f4f4a; font-size: 18px; }
          table  { width: 100%; border-collapse: collapse; }
          th, td { padding: 12px 20px; text-align: left; border-bottom: 1px solid #eee; vertical-align: top; }
          th     { font-size: 13px; color: #667; }
          td.montant, th.montant { text-align: right; }
          .petit { color: #777; font-size: 13px; }
          .badge { display: inline-block; padding: 3px 12px; border-radius: 99px; font-size: 13px; font-weight: 600; }
          .recu     { background: #dcfce7; color: #166534; }
          .non-recu { background: #fee2e2; color: #991b1b; }
          .sous-total { padding: 12px 20px; text-align: right; font-weight: 600; background: #fafafa; }
          .bilan { display: flex; gap: 16px; flex-wrap: wrap; }
          .carte { flex: 1; min-width: 190px; background: #fff; border-left: 6px solid #0f766e; border-radius: 6px; padding: 14px 18px; box-shadow: 0 1px 4px rgba(0,0,0,.15); }
          .carte b { display: block; font-size: 26px; margin-top: 4px; }
          .carte.alerte { border-left-color: #dc2626; }
        </style>
      </head>
      <body>
        <header>
          <h1>Suivi des mandats</h1>
          <p>Rapport généré à partir du document XML</p>
        </header>
        <main>

          <!-- une section par date : on garde seulement le premier mandat de chaque date -->
          <xsl:for-each select="mandat[generate-id() = generate-id(key('parDate', @date)[1])]">
            <xsl:variable name="jour" select="key('parDate', @date)"/>
            <section>
              <h2>
                Mandats du
                <xsl:call-template name="date"><xsl:with-param name="d" select="@date"/></xsl:call-template>
              </h2>
              <table>
                <tr>
                  <th>N°</th>
                  <th>Expéditeur</th>
                  <th>Destinataire</th>
                  <th class="montant">Montant</th>
                  <th>État</th>
                </tr>
                <xsl:apply-templates select="$jour"/>
              </table>
              <div class="sous-total">
                Sous-total du jour : <xsl:value-of select="sum($jour/@montant)"/> DH
                (<xsl:value-of select="count($jour)"/> mandat<xsl:if test="count($jour) &gt; 1">s</xsl:if>)
              </div>
            </section>
          </xsl:for-each>

          <!-- bilan général -->
          <div class="bilan">
            <div class="carte">Montant total<b><xsl:value-of select="sum(mandat/@montant)"/> DH</b></div>
            <div class="carte">Nombre de mandats<b><xsl:value-of select="count(mandat)"/></b></div>
            <div class="carte">Reçus
              <b><xsl:value-of select="count(mandat[@etat='reçu'])"/></b>
              <span class="petit"><xsl:value-of select="sum(mandat[@etat='reçu']/@montant)"/> DH</span>
            </div>
            <div class="carte alerte">Non reçus
              <b><xsl:value-of select="count(mandat[@etat='non reçu'])"/></b>
              <span class="petit"><xsl:value-of select="sum(mandat[@etat='non reçu']/@montant)"/> DH</span>
            </div>
          </div>

        </main>
      </body>
    </html>
  </xsl:template>

  <!-- une ligne par mandat -->
  <xsl:template match="mandat">
    <tr>
      <td><xsl:value-of select="@num"/></td>
      <td><xsl:apply-templates select="expediteur"/></td>
      <td><xsl:apply-templates select="destinataire"/></td>
      <td class="montant"><xsl:value-of select="@montant"/> DH</td>
      <td>
        <xsl:choose>
          <xsl:when test="@etat = 'reçu'"><span class="badge recu">reçu</span></xsl:when>
          <xsl:otherwise><span class="badge non-recu"><xsl:value-of select="@etat"/></span></xsl:otherwise>
        </xsl:choose>
      </td>
    </tr>
  </xsl:template>

  <!-- expéditeur et destinataire : même présentation -->
  <xsl:template match="expediteur | destinataire">
    <strong><xsl:value-of select="@prenom"/><xsl:text> </xsl:text><xsl:value-of select="@nom"/></strong><br/>
    <span class="petit">CIN <xsl:value-of select="@cin"/> | <xsl:value-of select="@ville"/></span>
  </xsl:template>

  <!-- 2007-1-1 devient 2007-01-01 -->
  <xsl:template name="date">
    <xsl:param name="d"/>
    <xsl:variable name="reste" select="substring-after($d, '-')"/>
    <xsl:value-of select="concat(substring-before($d, '-'), '-',
                                 format-number(substring-before($reste, '-'), '00'), '-',
                                 format-number(substring-after($reste, '-'), '00'))"/>
  </xsl:template>

</xsl:stylesheet>
