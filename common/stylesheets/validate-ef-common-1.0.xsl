<?xml version="1.0" encoding="UTF-8"?>
<!-- ILCD Format Version 1.1_SNAPSHOT Tools Build 1016 -->
<!-- common stylesheet for validation v1.0 -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exslt="http://exslt.org/common" xmlns:categories="http://lca.jrc.it/ILCD/Categories"
    xmlns:locations="http://lca.jrc.it/ILCD/Locations" xmlns:lciamethodologies="http://lca.jrc.it/ILCD/LCIAMethodologies" xmlns:process="http://lca.jrc.it/ILCD/Process"
    xmlns:lciamethod="http://lca.jrc.it/ILCD/LCIAMethod" xmlns:flow="http://lca.jrc.it/ILCD/Flow" xmlns:flowproperty="http://lca.jrc.it/ILCD/FlowProperty"
    xmlns:unitgroup="http://lca.jrc.it/ILCD/UnitGroup" xmlns:source="http://lca.jrc.it/ILCD/Source" xmlns:contact="http://lca.jrc.it/ILCD/Contact"
    xmlns:common="http://lca.jrc.it/ILCD/Common">

    <xsl:import href="common-1.0.xsl"/>

    <xsl:variable name="PEFCR_guidance_6_3_UUID" select="'e2ecfeb8-078c-4cee-9885-7135d35e4f10'"/>
    <xsl:variable name="OEFCR_guidance_6_3_UUID" select="'bb3e3630-543f-4210-97b0-2a239e40c0c0'"/>
    <xsl:variable name="PEF_suggestions_2019_UUID" select="'afc1ce43-e800-494b-aad4-46b9e8ea74da'"/>
    <xsl:variable name="OEF_suggestions_2019_UUID" select="'37d1d84f-0d67-4386-b1d1-a096eecb3274'"/>
    <xsl:variable name="EF_supporting_UUID" select="'2f8a3ebd-befc-4ea9-a6de-34bb6d426d2f'"/>
    <xsl:variable name="ILCD_EL_UUID" select="'d92a1a12-2545-49e2-a585-55c259997756'"/>
    <xsl:variable name="ISO_14040_UUID" select="'1ea48531-e397-4ca7-ac08-056e4fa11826'"/>
    <xsl:variable name="ISO_14044_UUID" select="'1adb438d-4a8b-4919-885e-0a66da3c0f2a'"/>
    <xsl:variable name="EF_2_0_UUID" select="'c2633e08-f120-4def-b761-a63acbd75d8c'"/>
    <xsl:variable name="EF_3_0_UUID" select="'3f5b0b56-60e6-4df7-869d-a811830386d9'"/>

    <xsl:variable name="EF_type_primary" select="'primary'"/>
    <xsl:variable name="EF_type_supporting" select="'supporting'"/>

    <xsl:variable name="EF_2_0" select="'EF 2.0'"/>
    <xsl:variable name="EF_3_0" select="'EF 3.0'"/>


    <!--
    check for:
    - all necessary compliance systems have been declared
    - the level of compliance regarding the different aspects are declared according to the EF Guide
    - no others have been declared
    -->
    <xsl:template name="checkEFComplianceDeclarations">
        <xsl:variable name="complianceSection" select="process:modellingAndValidation/process:complianceDeclarations"/>

        <xsl:variable name="EFtype">
            <xsl:call-template name="getEFType">
                <xsl:with-param name="complianceSection" select="$complianceSection"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:variable name="EFversion">
            <xsl:call-template name="getEFVersion">
                <xsl:with-param name="complianceSection" select="$complianceSection"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:message><xsl:value-of select="$EFtype"/> - <xsl:value-of select="$EFversion"/></xsl:message>

    </xsl:template>


    <!-- return the type of EF dataset - either primary or supporting -->
    <xsl:template name="getEFType">
        <xsl:param name="complianceSection"/>

        <xsl:variable name="node" select="exslt:node-set($complianceSection)"/>

        <xsl:choose>
            <xsl:when test="$node/common:referenceToComplianceSystem[@refObjectId=$PEFCR_guidance_6_3_UUID]">
                <xsl:value-of select="$EF_type_primary"/>
            </xsl:when>
            <xsl:when test="$node/common:referenceToComplianceSystem[@refObjectId=$OEFCR_guidance_6_3_UUID]">
                <xsl:value-of select="$EF_type_supporting"/>
            </xsl:when>
        </xsl:choose>
    </xsl:template>


    <!-- return the specific EF version that has been declared -->
    <xsl:template name="getEFVersion">
        <xsl:param name="complianceSection"/>

        <xsl:variable name="node" select="exslt:node-set($complianceSection)"/>

        <xsl:choose>
            <xsl:when test="$node/common:referenceToComplianceSystem[@refObjectId=$EF_3_0_UUID]">
                <xsl:value-of select="$EF_3_0"/>
            </xsl:when>
            <xsl:when test="$node/common:referenceToComplianceSystem[@refObjectId=$EF_2_0_UUID]">
                <xsl:value-of select="$EF_2_0"/>
            </xsl:when>
        </xsl:choose>
    </xsl:template>


</xsl:stylesheet>
