<?xml version="1.0" encoding="UTF-8"?>
<!-- ILCD Format Version 1.1_SNAPSHOT Tools Build 1016 -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exslt="http://exslt.org/common"
                xmlns:locations="http://lca.jrc.it/ILCD/Locations"
                xmlns:process="http://lca.jrc.it/ILCD/Process"
                xmlns:lciamethod="http://lca.jrc.it/ILCD/LCIAMethod"
                xmlns:common="http://lca.jrc.it/ILCD/Common"
                xmlns:ext="http://eplca.jrc.ec.europa.eu/ILCD/Extensions/2017">

    <xsl:import href="common-1.6.xsl"/>
    
    <xsl:param name="regionalizationLocations">
        <xsl:copy-of select="document('EF_Regionalization_Locations_Reference.xml')"/>
    </xsl:param>
    
     <xsl:template name="checkFieldsProcessEF">

		<!--  check DQI declarations only for datasets which are not declared as "EF non-primary supporting data set" -->
		<xsl:if test="not(process:modellingAndValidation/process:complianceDeclarations/process:compliance/common:referenceToComplianceSystem[@refObjectId = '2f8a3ebd-befc-4ea9-a6de-34bb6d426d2f'])">
			<xsl:call-template name="checkDQI">
			    <xsl:with-param name="indicatorName" select="'Technological representativeness'"/>
			</xsl:call-template>
			<xsl:call-template name="checkDQI">
			    <xsl:with-param name="indicatorName" select="'Time representativeness'"/>
			</xsl:call-template>
			<xsl:call-template name="checkDQI">
			    <xsl:with-param name="indicatorName" select="'Geographical representativeness'"/>
			</xsl:call-template>
			<xsl:call-template name="checkDQI">
			    <xsl:with-param name="indicatorName" select="'Precision'"/>
			</xsl:call-template>
			<xsl:call-template name="checkDQI">
			    <xsl:with-param name="indicatorName" select="'Overall quality'"/>
			</xsl:call-template>
		</xsl:if>        
         
         <xsl:call-template name="checkLocationsForFlowRegionalization"/>
         
    </xsl:template>


    <xsl:template name="checkDQI">
        <xsl:param name="indicatorName"/>

        <xsl:for-each select="process:modellingAndValidation/process:validation/process:review[@type='Accredited third party review' or @type='Independent external review' or @type='Independent review panel']">
            <xsl:variable name="DQIvalue" select="common:dataQualityIndicators/common:dataQualityIndicator[@name=$indicatorName]/@value"/>
            <xsl:variable name="DQIvalueNumeric" select="common:dataQualityIndicators/common:dataQualityIndicator[@name=$indicatorName]/@ext:numericValue"/>
            <xsl:variable name="DQIvalueNumericCount" select="count(common:dataQualityIndicators/common:dataQualityIndicator[@name=$indicatorName]/@ext:numericValue)"/>

            <xsl:variable name="reviewType" select="@type"/>

            <xsl:variable name="commonMessagePrefix">
                <xsl:text>Review '</xsl:text><xsl:value-of select="$reviewType"/><xsl:text>', Data Quality Indicator for '</xsl:text><xsl:value-of select="$indicatorName"/><xsl:text>'</xsl:text>
            </xsl:variable>

            <xsl:choose>
                <xsl:when test="string($DQIvalue)=''">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
                        <xsl:with-param name="message"><xsl:value-of select="$commonMessagePrefix"/> must be present in both textual and numerical form.</xsl:with-param>
                    </xsl:call-template>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:choose>
                        <xsl:when test="$DQIvalue='Very good' or $DQIvalue='Good' or $DQIvalue='Fair'">
                            <!-- we're good -->
                        </xsl:when>
                        <xsl:otherwise>
                            <xsl:call-template name="validationEvent">
                                <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
                                <xsl:with-param name="message"><xsl:value-of select="$commonMessagePrefix"/> must be either "Very good", "Good" or "Fair", but is "<xsl:value-of select="$DQIvalue"/>".</xsl:with-param>
                            </xsl:call-template>
                        </xsl:otherwise>
                    </xsl:choose>

                    <!-- now let's check whether textual and numerical values match -->
                    <xsl:variable name="DQIValueCheckResult">
                        <!-- disable for now -->
                        <xsl:value-of select="'true'"/>
<!--                        <xsl:call-template name="checkDQIValue">-->
<!--                            <xsl:with-param name="textValue" select="$DQIvalue"/>-->
<!--                            <xsl:with-param name="numericValue" select="$DQIvalueNumeric"/>-->
<!--                        </xsl:call-template>-->
                    </xsl:variable>

                    <xsl:if test="$DQIvalueNumericCount = 0">
                        <xsl:call-template name="validationEvent">
                            <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
                            <xsl:with-param name="message"><xsl:value-of select="$commonMessagePrefix"/>: numerical value is required.</xsl:with-param>
                        </xsl:call-template>
                    </xsl:if>

                    <xsl:if test="$DQIvalueNumericCount != 0 and $DQIValueCheckResult = 'false'">
                        <xsl:variable name="valuesMappingHint">
                            <xsl:text>The correct mapping is: 1.0 ≦ r ≦ 1.5: Very good / 1.5 ≨ r ≦ 2.0: Good / 2.0 ≨ r ≦ 3.0: Fair / 3.0 ≨ r ≦ 4.0: Poor / 4.0 ≨ r ≦ 5.0: Very poor</xsl:text>
                        </xsl:variable>
                        <xsl:call-template name="validationEvent">
                            <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
                            <xsl:with-param name="message"><xsl:value-of select="$commonMessagePrefix"/>: textual value "<xsl:value-of select="$DQIvalue"/>" does not match numerical value "<xsl:value-of select="$DQIvalueNumeric"/>". <xsl:value-of
                                    select="$valuesMappingHint"/></xsl:with-param>
                        </xsl:call-template>
                    </xsl:if>

                </xsl:otherwise>
            </xsl:choose>

        </xsl:for-each>

    </xsl:template>

    <!-- (currently not used) this is the mapping from the format extension spec -->
    <xsl:template name="checkDQIValue">
        <xsl:param name="textValue"/>
        <xsl:param name="numericValue"/>

        <!-- here's the mapping from the spec
        1.0 ≦ r ≦ 1.5   Very good
    	1.6 ≨ r ≦ 2.5  	Good
	    2.6 ≨ r ≦ 3.5  	Fair
	    3.6 ≨ r ≦ 4.5  	Poor
	    4.6 ≨ r ≦ 5.0  	Very poor

	    We'll CUT anything to the first post-comma digit and then apply this mapping.
        -->

        <xsl:variable name="resultingNumericValue" select="floor(number($numericValue) * 10) div 10"/>

        <xsl:choose>
            <xsl:when test="$textValue='Very good' and $resultingNumericValue &gt;= 1.0 and $resultingNumericValue &lt;= 1.5">
                <xsl:value-of select="string(true())"/>
            </xsl:when>
            <xsl:when test="$textValue='Good' and $resultingNumericValue &gt;= 1.6 and $resultingNumericValue &lt;= 2.5">
                <xsl:value-of select="string(true())"/>
            </xsl:when>
            <xsl:when test="$textValue='Fair' and $resultingNumericValue &gt;= 2.6 and $resultingNumericValue &lt;= 3.5">
                <xsl:value-of select="string(true())"/>
            </xsl:when>
            <xsl:when test="$textValue='Poor' and $resultingNumericValue &gt;= 3.6 and $resultingNumericValue &lt;= 4.5">
                <xsl:value-of select="string(true())"/>
            </xsl:when>
            <xsl:when test="$textValue='Very poor' and $resultingNumericValue &gt;= 4.6 and $resultingNumericValue &lt;= 5">
                <xsl:value-of select="string(true())"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="string(false())"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <!-- (currently not used) these are the rules defined in some PEF documents, we have rolled back the checks to the previous rules -->
    <xsl:template name="checkDQIValueAccordingToPEFDocs">
        <xsl:param name="textValue"/>
        <xsl:param name="numericValue"/>

        <!-- here's the mapping from the spec
        1.0 ≦ r ≦ 1.5   Very good
    	1.5 ≨ r ≦ 2.0  	Good
	    2.0 ≨ r ≦ 3.0  	Fair
	    3.0 ≨ r ≦ 4.5  	Poor
	    4.0 ≨ r ≦ 5.0  	Very poor

	    We'll round anything to the first post-comma digit and then apply this mapping.

        -->

        <xsl:variable name="resultingNumericValue" select="floor(number($numericValue) * 10) div 10"/>

        <xsl:choose>
            <xsl:when test="$textValue='Very good' and $resultingNumericValue &gt;= 1.0 and $resultingNumericValue &lt;= 1.5">
                <xsl:value-of select="string(true())"/>
            </xsl:when>
            <xsl:when test="$textValue='Good' and $resultingNumericValue &gt; 1.5 and $resultingNumericValue &lt;= 2.0">
                <xsl:value-of select="string(true())"/>
            </xsl:when>
            <xsl:when test="$textValue='Fair' and $resultingNumericValue &gt; 2.0 and $resultingNumericValue &lt;= 3.0">
                <xsl:value-of select="string(true())"/>
            </xsl:when>
            <xsl:when test="$textValue='Poor' and $resultingNumericValue &gt; 3.0 and $resultingNumericValue &lt;= 4.0">
                <xsl:value-of select="string(true())"/>
            </xsl:when>
            <xsl:when test="$textValue='Very poor' and $resultingNumericValue &gt; 4.0 and $resultingNumericValue &lt;= 5">
                <xsl:value-of select="string(true())"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="string(false())"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>


    <xsl:template name="checkEFReferenceFlowConstraints">

        <!-- only one reference flow is allowed -->

        <xsl:variable name="numRefFlows">
            <xsl:value-of select="count(/process:processDataSet/process:processInformation/process:quantitativeReference/process:referenceToReferenceFlow)"/>
        </xsl:variable>

        <xsl:if test="$numRefFlows &gt; 1">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">Only one reference flow is allowed as per EF modelling requirements, but <xsl:value-of select="$numRefFlows"/> reference flows have been found to be declared.</xsl:with-param>
            </xsl:call-template>
        </xsl:if>

    </xsl:template>


    <xsl:template name="checkLCIAResults">

        <!-- only for "non-supporting processes -->
        <xsl:if test="not(process:modellingAndValidation/process:complianceDeclarations/process:compliance/common:referenceToComplianceSystem[@refObjectId = '2f8a3ebd-befc-4ea9-a6de-34bb6d426d2f'])">

            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'b5c632be-def3-11e6-bf01-fe55135034f3'"/>
                <xsl:with-param name="name" select="'Ionising radiation, human health'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'b5c629d6-def3-11e6-bf01-fe55135034f3'"/>
                <xsl:with-param name="name" select="'Ozone depletion'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'b5c619fa-def3-11e6-bf01-fe55135034f3'"/>
                <xsl:with-param name="name" select="'Eutrophication marine'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'b5c614d2-def3-11e6-bf01-fe55135034f3'"/>
                <xsl:with-param name="name" select="'Eutrophication, terrestrial'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'b5c611c6-def3-11e6-bf01-fe55135034f3'"/>
                <xsl:with-param name="name" select="'Acidification'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'b5c610fe-def3-11e6-bf01-fe55135034f3'"/>
                <xsl:with-param name="name" select="'Photochemical ozone formation - human health'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'b5c602c6-def3-11e6-bf01-fe55135034f3'"/>
                <xsl:with-param name="name" select="'EF-particulate Matter'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'b53ec18f-7377-4ad3-86eb-cc3f4f276b2b'"/>
                <xsl:with-param name="name" select="'Eutrophication, freshwater'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'6209b35f-9447-40b5-b68c-a1099e3674a0'"/>
                <xsl:with-param name="name" select="'Climate change'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'b2ad6890-c78d-11e6-9d9d-cec0c932ce01'"/>
                <xsl:with-param name="name" select="'Land use'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'b2ad66ce-c78d-11e6-9d9d-cec0c932ce01'"/>
                <xsl:with-param name="name" select="'Water use'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'b2ad6494-c78d-11e6-9d9d-cec0c932ce01'"/>
                <xsl:with-param name="name" select="'Resource use, minerals and metals'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'b2ad6110-c78d-11e6-9d9d-cec0c932ce01'"/>
                <xsl:with-param name="name" select="'Resource use, fossils'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'7cfdcfcf-b222-4b26-888a-a55f9fbf7ac8'"/>
                <xsl:with-param name="name" select="'Human toxicity, non-cancer'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'2299222a-bbd8-474f-9d4f-4dd1f18aea7c'"/>
                <xsl:with-param name="name" select="'Human toxicity, cancer'"/>
            </xsl:call-template>
            <xsl:call-template name="checkLCIAResult">
                <xsl:with-param name="uuid" select="'05316e7a-b254-4bea-9cf0-6bf33eb5c630'"/>
                <xsl:with-param name="name" select="'Ecotoxicity, freshwater'"/>
            </xsl:call-template>
        </xsl:if>
    </xsl:template>

    <!-- all datasets: EF regionalization locations -->

    <xsl:template name="checkLocationsForFlowRegionalization">
    
        <xsl:for-each select="/process:processDataSet/process:exchanges/process:exchange/process:location">
            <xsl:call-template name="checkLocationSpecial">
                <xsl:with-param name="messageSuffix" select="'exchange'"/>
            </xsl:call-template>
        </xsl:for-each>

        <xsl:for-each select="/lciamethod:LCIAMethodDataSet/lciamethod:characterisationFactors/lciamethod:factor/lciamethod:location">
            <xsl:call-template name="checkLocationSpecial">
                <xsl:with-param name="messageSuffix" select="'exchange'"/>
            </xsl:call-template>
        </xsl:for-each>
        
    </xsl:template>

    <!-- we need to override the regular locations checks -->
    <xsl:template match="/process:processDataSet/process:exchanges/process:exchange/process:location" priority="100"/>
    
    <xsl:template match="/lciamethod:LCIAMethodDataSet/lciamethod:characterisationFactors/lciamethod:factor/lciamethod:location" priority="100"/>


    <xsl:template name="checkLocationSpecial">
        <xsl:param name="messageSuffix"/>
        
        <xsl:variable name="presentLocation" select="."/>
        
        <xsl:if test="count(exslt:node-set($regionalizationLocations)/locations:ILCDLocations/locations:location[@value=$presentLocation])=0 and $presentLocation!=''">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="type" select="'error'"/>
                <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
                <xsl:with-param name="message">Location "<xsl:value-of select="."/>" is not valid for <xsl:value-of select="$messageSuffix"/></xsl:with-param>
            </xsl:call-template>
        </xsl:if>
        
        
    </xsl:template>
    
</xsl:stylesheet>
