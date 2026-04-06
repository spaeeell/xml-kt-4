<xsl:stylesheet version="1.0" 
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="xml" />
  <xsl:template match="items">
    <xsl:processing-instruction name="xml">version="1.0"</xsl:processing-instruction>
    <xsl:element name="goods">
      <xsl:comment>Всего элементов:        
        <xsl:value-of select="count(element)" />
      </xsl:comment>
      <xsl:apply-templates select="element" />
    </xsl:element>
  </xsl:template>

  <xsl:template match="element">
    <xsl:element name="{@name}">
      <xsl:value-of select="@value" />
    </xsl:element>
  </xsl:template>
</xsl:stylesheet>