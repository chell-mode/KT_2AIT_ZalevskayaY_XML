<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:key name="ixCity" match="/orgs/item" use="@city"/>
  <xsl:key name="ixOrg" match="/orgs/item" use="concat(@city, '~', @org)"/>

  <xsl:template match="/">
    <html>
      <head>
        <title>Города</title>
      </head>
      <body>
        <h1>Города и компании</h1>
        <xsl:variable name="cities"
                      select="/orgs/item[generate-id(.) = generate-id(key('ixCity', @city))]"/>
        <ul>
          <xsl:for-each select="$cities">
            <li>
              <h3><xsl:value-of select="@city"/></h3>
              <p>Всего товаров: <xsl:value-of select="count(key('ixCity', @city))"/></p>
              <xsl:variable name="orgs"
                            select="key('ixCity', @city)[generate-id(.) = generate-id(key('ixOrg', concat(@city, '~', @org)))]"/>
              <xsl:for-each select="$orgs">
                <ul>
                  <li>
                    <h4><xsl:value-of select="@org"/></h4>
                    <p>Всего товаров: <xsl:value-of select="count(key('ixOrg', concat(@city, '~', @org)))"/></p>
                    <ul>
                      <xsl:for-each select="key('ixOrg', concat(@city, '~', @org))">
                        <xsl:sort select="@title"/>
                        <li><xsl:value-of select="@title"/></li>
                      </xsl:for-each>
                    </ul>
                  </li>
                </ul>
              </xsl:for-each>
            </li>
          </xsl:for-each>
        </ul>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
