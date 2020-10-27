<?xml version="1.0" encoding="UTF-8"?>
<!-- ILCD Format Version 1.1_SNAPSHOT Tools Build 1016 -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exslt="http://exslt.org/common"
   xmlns:process="http://lca.jrc.it/ILCD/Process" xmlns:lcm="http://eplca.jrc.ec.europa.eu/ILCD/LifeCycleModel/2017"
   xmlns:common="http://lca.jrc.it/ILCD/Common">

   <xsl:include href="validate-common-1.0.xsl"/>

   <xsl:output indent="no" method="text"/>

   <xsl:variable name="version" select="'1.1'"/>

   <xsl:template match="/">
      <xsl:apply-templates select="/*/@version"/>
      <xsl:apply-templates/>
   </xsl:template>


   <xsl:template match="ILCD">
      <xsl:for-each select="child::*">
         <xsl:apply-templates/>
      </xsl:for-each>
   </xsl:template>


   <!-- process dataset-specific validation -->
   <xsl:template match="lcm:lifeCycleModelDataSet">
      <!-- #1: multiplicaton factor present -->
   
   
   </xsl:template>

   <xsl:template name="checkMultiplicationFactor">
   
   </xsl:template>



   <xsl:template match="* | @*">
      <xsl:apply-templates select="* | @*"/>
   </xsl:template>

   <xsl:template match="text()"/>

   <!-- check version attribute -->
   <xsl:template match="/*/@version">
      <xsl:if test="string(.) != $version">
         <xsl:call-template name="validationEvent">
            <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
            <xsl:with-param name="message">Invalid schema version found in input document: <xsl:value-of select="."/> found, <xsl:value-of select="$version"/>
               expected.</xsl:with-param>
         </xsl:call-template>
      </xsl:if>
   </xsl:template>


</xsl:stylesheet>
