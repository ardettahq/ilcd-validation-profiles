<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ilcd="http://lca.jrc.it/ILCD" xmlns:process="http://lca.jrc.it/ILCD/Process"
    xmlns:common="http://lca.jrc.it/ILCD/Common" xmlns:categories="http://lca.jrc.it/ILCD/Categories" xmlns:xs="http://www.w3.org/2001/XMLSchema">

    <xsl:variable name="PROCESS" select="'processDataSet'"/>
    <xsl:variable name="FLOW" select="'flowDataSet'"/>
    <xsl:variable name="FLOWPROPERTY" select="'flowPropertyDataSet'"/>
    <xsl:variable name="UNITGROUP" select="'unitGroupDataSet'"/>
    <xsl:variable name="SOURCE" select="'sourceDataSet'"/>
    <xsl:variable name="CONTACT" select="'contactDataSet'"/>
    <xsl:variable name="LCIAMETHOD" select="'LCIAMethodDataSet'"/>
    <xsl:variable name="WRAPPER" select="'ILCD'"/>

    <xsl:template name="event">
        <xsl:param name="type"/>
        <xsl:param name="eventType" select="'error'"/>
        <xsl:param name="message"/>
        <xsl:message><xsl:value-of select="$type"/><xsl:text> </xsl:text><xsl:value-of select="$eventType"/><xsl:text>: </xsl:text><xsl:value-of select="$message"/></xsl:message>
    </xsl:template>

    <xsl:template name="validationEvent">
        <xsl:param name="message"/>
        <xsl:param name="type" select="'error'"/>
        <xsl:call-template name="event">
            <xsl:with-param name="type" select="'Validation'"/>
            <xsl:with-param name="eventType" select="$type"/>
            <xsl:with-param name="message" select="$message"/>
            <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
        </xsl:call-template>
    </xsl:template>


</xsl:stylesheet>
