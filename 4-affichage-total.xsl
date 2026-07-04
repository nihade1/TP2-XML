<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <!-- ========================================================
         Q4 : affiche TOUTES les données du relevé au format HTML
              + total des opérations CREDIT et total des DEBIT
         ======================================================== -->

    <xsl:template match="/releve">
        <html>
            <head>
                <meta charset="UTF-8"/>
                <title>Relevé de compte</title>
                <style>
                    body   { font-family: Arial, sans-serif; margin: 30px; color: #222; }
                    h1     { color: #1a4d80; }
                    .info  { background:#eef4fb; padding:12px 16px; border-radius:6px;
                             display:inline-block; margin-bottom:20px; }
                    .info span { font-weight:bold; }
                    table  { border-collapse: collapse; width: 100%; margin-top: 10px; }
                    th, td { border: 1px solid #b7c4d4; padding: 8px 12px; text-align: left; }
                    th     { background:#1a4d80; color:#fff; }
                    tr:nth-child(even) { background:#f3f6fa; }
                    .credit { color:#0a7d2c; font-weight:bold; }
                    .debit  { color:#c0392b; font-weight:bold; }
                    .totaux { margin-top:20px; }
                    .totaux td { font-weight:bold; }
                    .tc { background:#e7f6ec; }
                    .td2{ background:#fbecea; }
                    .amount { text-align:right; }
                </style>
            </head>
            <body>
                <h1>Relevé de compte bancaire</h1>

                <div class="info">
                    <div>RIB : <span><xsl:value-of select="@RIB"/></span></div>
                    <div>Date du relevé : <span><xsl:value-of select="dateReleve"/></span></div>
                    <div>Solde : <span><xsl:value-of select="solde"/></span></div>
                    <div>Période :
                        <span><xsl:value-of select="operations/@dateDebut"/></span>
                        au
                        <span><xsl:value-of select="operations/@dateFin"/></span>
                    </div>
                </div>

                <h2>Opérations</h2>
                <table>
                    <tr>
                        <th>Type</th>
                        <th>Date</th>
                        <th class="amount">Montant</th>
                        <th>Description</th>
                    </tr>
                    <xsl:for-each select="operations/operation">
                        <tr>
                            <td>
                                <xsl:attribute name="class">
                                    <xsl:choose>
                                        <xsl:when test="@type='CREDIT'">credit</xsl:when>
                                        <xsl:otherwise>debit</xsl:otherwise>
                                    </xsl:choose>
                                </xsl:attribute>
                                <xsl:value-of select="@type"/>
                            </td>
                            <td><xsl:value-of select="@date"/></td>
                            <td class="amount"><xsl:value-of select="@montant"/></td>
                            <td><xsl:value-of select="@description"/></td>
                        </tr>
                    </xsl:for-each>
                </table>

                <!-- Totaux calculés avec la fonction sum() sur un filtre par type -->
                <table class="totaux">
                    <tr class="tc">
                        <td>Total des opérations CREDIT</td>
                        <td class="amount">
                            <xsl:value-of select="sum(operations/operation[@type='CREDIT']/@montant)"/>
                        </td>
                    </tr>
                    <tr class="td2">
                        <td>Total des opérations DEBIT</td>
                        <td class="amount">
                            <xsl:value-of select="sum(operations/operation[@type='DEBIT']/@montant)"/>
                        </td>
                    </tr>
                    <tr>
                        <td>Solde des mouvements (CREDIT - DEBIT)</td>
                        <td class="amount">
                            <xsl:value-of select="sum(operations/operation[@type='CREDIT']/@montant)
                                                - sum(operations/operation[@type='DEBIT']/@montant)"/>
                        </td>
                    </tr>
                </table>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
