<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <!-- ========================================================
         Q5 : affiche au format HTML uniquement les opérations
              de type CREDIT du relevé bancaire
         ======================================================== -->

    <xsl:template match="/releve">
        <html>
            <head>
                <meta charset="UTF-8"/>
                <title>Opérations CREDIT</title>
                <style>
                    body   { font-family: Arial, sans-serif; margin: 30px; color: #222; }
                    h1     { color: #0a7d2c; }
                    .info  { background:#e7f6ec; padding:12px 16px; border-radius:6px;
                             display:inline-block; margin-bottom:20px; }
                    .info span { font-weight:bold; }
                    table  { border-collapse: collapse; width: 100%; margin-top: 10px; }
                    th, td { border: 1px solid #a9d6b8; padding: 8px 12px; text-align: left; }
                    th     { background:#0a7d2c; color:#fff; }
                    tr:nth-child(even) { background:#f1faf3; }
                    .amount { text-align:right; }
                    tfoot td { font-weight:bold; background:#d8f0e0; }
                </style>
            </head>
            <body>
                <h1>Opérations de type CREDIT</h1>

                <div class="info">
                    <div>RIB : <span><xsl:value-of select="@RIB"/></span></div>
                    <div>Date du relevé : <span><xsl:value-of select="dateReleve"/></span></div>
                </div>

                <table>
                    <thead>
                        <tr>
                            <th>Date</th>
                            <th class="amount">Montant</th>
                            <th>Description</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- On ne sélectionne que les opérations CREDIT -->
                        <xsl:for-each select="operations/operation[@type='CREDIT']">
                            <tr>
                                <td><xsl:value-of select="@date"/></td>
                                <td class="amount"><xsl:value-of select="@montant"/></td>
                                <td><xsl:value-of select="@description"/></td>
                            </tr>
                        </xsl:for-each>
                    </tbody>
                    <tfoot>
                        <tr>
                            <td>Total CREDIT</td>
                            <td class="amount">
                                <xsl:value-of select="sum(operations/operation[@type='CREDIT']/@montant)"/>
                            </td>
                            <td>
                                (<xsl:value-of select="count(operations/operation[@type='CREDIT'])"/> opération(s))
                            </td>
                        </tr>
                    </tfoot>
                </table>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
