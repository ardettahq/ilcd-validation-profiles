<?xml version="1.0" encoding="UTF-8"?>
<!-- ILCD Format Version 1.1_SNAPSHOT Tools Build 1016 -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exslt="http://exslt.org/common" xmlns:categories="http://lca.jrc.it/ILCD/Categories"
    xmlns:locations="http://lca.jrc.it/ILCD/Locations" xmlns:lciamethodologies="http://lca.jrc.it/ILCD/LCIAMethodologies" xmlns:process="http://lca.jrc.it/ILCD/Process"
    xmlns:lciamethod="http://lca.jrc.it/ILCD/LCIAMethod" xmlns:flow="http://lca.jrc.it/ILCD/Flow" xmlns:flowproperty="http://lca.jrc.it/ILCD/FlowProperty"
    xmlns:unitgroup="http://lca.jrc.it/ILCD/UnitGroup" xmlns:source="http://lca.jrc.it/ILCD/Source" xmlns:contact="http://lca.jrc.it/ILCD/Contact"
    xmlns:common="http://lca.jrc.it/ILCD/Common" xmlns:epd="http://www.iai.kit.edu/EPD/2013" xmlns:matml="http://www.matml.org/">

    <xsl:import href="validate-common-1.0.xsl"/>

    <xsl:template match="/">
        <xsl:apply-templates/>
    </xsl:template>

   <xsl:template match="process:processDataSet">
      <xsl:call-template name="checkFieldsPresence"/>
   </xsl:template>
   
   <xsl:template name="checkFieldsPresence">
      
      <xsl:call-template name="checkPresence">
         <xsl:with-param name="element" select="process:processInformation/process:dataSetInformation/process:name/process:baseName[@xml:lang='en']"/>
         <xsl:with-param name="elementDesc" select="'name (in English)'"/>
         <xsl:with-param name="messagePrefix"/>
      </xsl:call-template>
      
      <xsl:call-template name="checkPresence">
         <xsl:with-param name="element" select="process:processInformation/process:technology/process:technologyDescriptionAndIncludedProcesses[@xml:lang='en']"/>
         <xsl:with-param name="elementDesc" select="'technology description (in English)'"/>
         <xsl:with-param name="messagePrefix"/>
      </xsl:call-template>
      
   </xsl:template>

    <xsl:template match="*[local-name()='classificationInformation']" priority="1000"/>

</xsl:stylesheet>
