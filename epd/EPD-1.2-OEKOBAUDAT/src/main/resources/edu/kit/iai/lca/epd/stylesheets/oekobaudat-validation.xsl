<?xml version="1.0" encoding="UTF-8"?>
<!-- ILCD Format Version 1.1_SNAPSHOT Tools Build 1016 -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:process="http://lca.jrc.it/ILCD/Process"
                xmlns:flow="http://lca.jrc.it/ILCD/Flow" xmlns:common="http://lca.jrc.it/ILCD/Common" xmlns:epd="http://www.iai.kit.edu/EPD/2013"
                xmlns:epd2="http://www.indata.network/EPD/2019" xmlns:matml="http://www.matml.org/">

    <xsl:import href="validate-common-1.5.xsl"/>

    <xsl:template match="/">
        <xsl:apply-templates/>
    </xsl:template>


    <xsl:template match="process:processDataSet">
        <xsl:call-template name="checkFieldsPresence"/>
        <xsl:apply-templates/>
    </xsl:template>


    <xsl:template match="flow:flowDataSet">
        <xsl:call-template name="checkFlowMaterialProperties"/>
    </xsl:template>


    <xsl:variable name="allowedPOsLiteral">
        <po uuid="42398bec-0af8-444e-9221-d40be4c4f553" name="Bau EPD GmbH"/>
        <po uuid="04139674-a3dc-4670-a7e1-c3ca48dd13d9" name="Dachverband Lehm e.V."/>
        <po uuid="d274cff2-5fbd-11db-b0de-0800200c9a66" name="European Aluminium Association"/>
        <po uuid="bdf65bd4-c474-4c23-8269-124ba43fa2b9" name="ift Rosenheim"/>
        <po uuid="d111dbec-b024-4be5-86c5-752d6eb2cf95" name="Institut Bauen und Umwelt e.V."/>
        <po uuid="eb52a9a8-9d0f-40ce-a5c9-7b78f5615e5a" name="Kiwa-Ecobility Experts"/>
        <po uuid="623edf96-39d1-4e6f-9892-674c7228546b" name="Sphera Solutions GmbH"/>
        <po uuid="7ac81002-181b-4302-827e-7ccc1a3730f0" name="Thünen-Institut für Holzforschung"/>
    </xsl:variable>

    <xsl:variable name="allowedPOsUUIDs" select="document('')//xsl:variable[@name='allowedPOsLiteral']/*" />


    <xsl:template match="common:referenceToRegistrationAuthority">

        <xsl:variable name="validOptions">
            <xsl:for-each select="$allowedPOsUUIDs">
                <xsl:variable name="currentPOUUID" select="./@uuid"/>
                <xsl:variable name="currentPOName" select="./@name"/>
                <xsl:text>
</xsl:text><xsl:value-of select="$currentPOName"/><xsl:text> (</xsl:text><xsl:value-of select="$currentPOUUID"/><xsl:text>)</xsl:text>
            </xsl:for-each>
        </xsl:variable>

        <xsl:variable name="isValid">
            <xsl:call-template name="checkReferenceAuthority">
                <xsl:with-param name="uuid" select="@refObjectId"/>
            </xsl:call-template>
        </xsl:variable>

<!--        <xsl:message>isvalid: <xsl:value-of select="$isValid"/></xsl:message>-->

        <xsl:if test="$isValid!='true'">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">Invalid EPD Program Operator '<xsl:value-of select="common:shortDescription[1]/text()"/> (<xsl:value-of select="@refObjectId"/>)' specified under registrationAuthority. Valid options are <xsl:value-of
                        select="$validOptions"/>.</xsl:with-param>
            </xsl:call-template>
        </xsl:if>
    </xsl:template>

    <!-- arguments: uuid - the UUID to check
         returns:   'true' if UUID is in allow-list, empty string if not  -->
    <xsl:template name="checkReferenceAuthority">
        <xsl:param name="uuid"/>

<!--        <xsl:message>checking: <xsl:value-of select="$uuid"/></xsl:message>-->

        <xsl:for-each select="$allowedPOsUUIDs">
            <xsl:variable name="currentPOUUID" select="./@uuid"/>
            <xsl:if test="$currentPOUUID=$uuid">
                <xsl:text>true</xsl:text>
<!--                <xsl:message>it's valid</xsl:message>-->
            </xsl:if>
        </xsl:for-each>
    </xsl:template>


    <xsl:template name="checkFlowMaterialProperties">
        <xsl:variable name="matMLContent" select="/flow:flowDataSet/flow:flowInformation/flow:dataSetInformation/common:other/matml:MatML_Doc"/>
        
        <xsl:variable name="numberOfDeclaredProperties" select="count($matMLContent/matml:Metadata/matml:PropertyDetails)"/>

  		  <xsl:variable name="refFP" select="/flow:flowDataSet/flow:flowProperties/flow:flowProperty[@dataSetInternalID=/flow:flowDataSet/flow:flowInformation/flow:quantitativeReference/flow:referenceToReferenceFlowProperty]/flow:referenceToFlowPropertyDataSet/@refObjectId" />
        
        <!-- any material properties declared? if reference flow property is "number of items", emit a warning, otherwise an error -->
        <xsl:choose>
            <xsl:when test="$numberOfDeclaredProperties=0 and $refFP!='01846770-4cfe-4a25-8ad9-919d8d378345'">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">No material properties are declared.</xsl:with-param>
                </xsl:call-template>
            </xsl:when>
            <xsl:when test="$numberOfDeclaredProperties=0 and $refFP='01846770-4cfe-4a25-8ad9-919d8d378345'">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">No material properties are declared.</xsl:with-param>
                    <xsl:with-param name="type" select="'warning'"/>
                </xsl:call-template>
            </xsl:when>
        </xsl:choose>

		<!-- evaluate reference flow property: -->
		<xsl:choose>
			<!-- Volume -->
			<xsl:when test="$refFP='93a60a56-a3c8-22da-a746-0800200c9a66'">
				<!-- require gross density -->
                <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='gross density'])=0">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="type" select="'warning'"/>
                        <xsl:with-param name="message">Reference flow property is 'Volume', but required material property 'gross density' is not declared.</xsl:with-param>
                    </xsl:call-template>                                                  
                </xsl:if>
			</xsl:when>
			<!-- Area -->
			<xsl:when test="$refFP='93a60a56-a3c8-19da-a746-0800200c9a66'">
				<!-- require grammage and thickness -->
                <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='grammage'])=0">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="message">Reference flow property is 'Area', but required material property 'grammage' is not declared.</xsl:with-param>
                    </xsl:call-template>                                                  
                </xsl:if>
                <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='layer thickness'])=0">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="message">Reference flow property is 'Area', but required material property 'layer thickness' is not declared.</xsl:with-param>
                    </xsl:call-template>                                                  
                </xsl:if>
			</xsl:when>
			<!-- Length -->
			<xsl:when test="$refFP='838aaa23-0117-11db-92e3-0800200c9a66'">
				<!-- require linear density -->
                <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='linear density'])=0">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="message">Reference flow property is 'Length', but required material property 'linear density' is not declared.</xsl:with-param>
                    </xsl:call-template>                                                  
                </xsl:if>
			</xsl:when>
            <!-- Mass -->
            <xsl:when test="$refFP='93a60a56-a3c8-11da-a746-0800200b9a66'">
                <!-- require gross density -->
                <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='gross density'])=0">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="type" select="'warning'"/>
                        <xsl:with-param name="message">Reference flow property is 'Mass', but required material property 'gross density' is not declared.</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>
            </xsl:when>
            <!-- Number of items -->
            <xsl:when test="$refFP='01846770-4cfe-4a25-8ad9-919d8d378345'">
                <!-- require weight per piece -->
                <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='weight per piece'])=0">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="type" select="'warning'"/>
                        <xsl:with-param name="message">Reference flow property is 'Number of items', but required material property 'weight per piece' is not declared.</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>
            </xsl:when>
			<!-- other -->
			<xsl:otherwise>
				<!-- require gross density -->
                <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='gross density'])=0">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="type" select="'warning'"/>
                        <xsl:with-param name="message">Required material property 'gross density' is not declared.</xsl:with-param>
                    </xsl:call-template>                                                  
                </xsl:if>
			
			</xsl:otherwise>
		</xsl:choose>		

		<!-- ref. flow's ref FP is Area -> require grammage, thickness -->       


        <!-- gross density must be equal to conv.factor to 1 kg -->       
<!--        <xsl:variable name="grossdensity" select="$matMLContent/matml:Material/matml:BulkDetails/matml:PropertyData[@property=//matml:Metadata/matml:PropertyDetails[matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='gross density']]/@id]/matml:Data/text()"/>        
        <xsl:variable name="convfactor" select="$matMLContent/matml:Material/matml:BulkDetails/matml:PropertyData[@property=//matml:Metadata/matml:PropertyDetails[matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='conversion factor to 1 kg']]/@id]/matml:Data/text()"/>

        <xsl:if test="$grossdensity!='' and $convfactor!='' and $grossdensity!=$convfactor">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">The value of the material property 'conversion factor to 1 kg' (<xsl:value-of select="$convfactor"/>) must match the value of the material property 'gross density' (<xsl:value-of select="$grossdensity"/>).</xsl:with-param>
            </xsl:call-template>                                                  
        </xsl:if>
-->
    </xsl:template>
    

    <xsl:template name="checkFieldsPresence">

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element"
                select="process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyzàáâãäåæçèéêëìíîïðñòóôõöøùúûüýþÿžšœ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏÐÑÒÓÔÕÖØÙÚÛÜÝÞŸŽŠŒ') = 'OEKOBAU.DAT']"/>
            <xsl:with-param name="elementDesc" select="'OEKOBAU.DAT categories'"/>
            <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:quantitativeReference/process:referenceToReferenceFlow"/>
            <xsl:with-param name="elementDesc" select="'reference to reference flow in section quantitative reference'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:time/common:referenceYear"/>
            <xsl:with-param name="elementDesc" select="'reference year'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:time/common:dataSetValidUntil"/>
            <xsl:with-param name="elementDesc" select="'data set valid until'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:geography/process:locationOfOperationSupplyOrProduction/@location"/>
            <xsl:with-param name="elementDesc" select="'location'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:technology/process:technologyDescriptionAndIncludedProcesses"/>
            <xsl:with-param name="elementDesc" select="'technology description'"/>
            <xsl:with-param name="messagePrefix"/>
            <xsl:with-param name="nonEmptyStrict" select="'true'"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:technology/process:technologicalApplicability"/>
            <xsl:with-param name="elementDesc" select="'technical purpose'"/>
            <xsl:with-param name="nonEmptyStrict" select="'true'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkValue">
            <xsl:with-param name="element" select="process:modellingAndValidation/process:LCIMethodAndAllocation/process:typeOfDataSet"/>
            <xsl:with-param name="value1" select="'EPD'"/>
            <xsl:with-param name="elementDesc" select="'type of dataset'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:modellingAndValidation/process:LCIMethodAndAllocation/common:other/epd:subType"/>
            <xsl:with-param name="elementDesc" select="'subtype of dataset'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkValue">
            <xsl:with-param name="element" select="process:modellingAndValidation/process:LCIMethodAndAllocation/common:other/epd:subType"/>
            <xsl:with-param name="value1" select="'generic dataset'"/>
            <xsl:with-param name="value2" select="'representative dataset'"/>
            <xsl:with-param name="value3" select="'average dataset'"/>
            <xsl:with-param name="value4" select="'specific dataset'"/>
            <xsl:with-param name="value5" select="'template dataset'"/>
            <xsl:with-param name="elementDesc" select="'type of dataset'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <!-- TODO: exactly one default scenario per group -->
        <!--        <xsl:if test="count(process:processInformation/process:dataSetInformation/common:other/epd:scenarios/epd:scenario)>0">
            <xsl:call-template name="checkPresence">
                <xsl:with-param name="element" select="process:processInformation/process:dataSetInformation/common:other/epd:scenarios/epd:scenarinno[@epd:default='true']"/>
                <xsl:with-param name="elementDesc" select="'Exactly one default scenario per group'"/>
                <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
                <xsl:with-param name="messagePrefix"/>
            </xsl:call-template>
        </xsl:if>
-->

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:modellingAndValidation/process:validation/process:review/common:referenceToNameOfReviewerAndInstitution"/>
            <xsl:with-param name="elementDesc" select="'Reviewer name and institution'"/>
            <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:dataSetVersion"/>
            <xsl:with-param name="elementDesc" select="'dataset version'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

 <!--       <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:dateOfLastRevision"/>
            <xsl:with-param name="elementDesc" select="'date of last revision'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>
-->
        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:referenceToOwnershipOfDataSet"/>
            <xsl:with-param name="elementDesc" select="'owner of dataset'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:referenceToPrecedingDataSetVersion"/>
            <xsl:with-param name="elementDesc" select="'reference to preceding version of dataset'"/>
            <xsl:with-param name="eventType" select="'warning'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:dataSetInformation/process:name/process:baseName[@xml:lang='en']"/>
            <xsl:with-param name="elementDesc" select="'name (in English)'"/>
            <xsl:with-param name="messagePrefix"/>
            <xsl:with-param name="nonEmptyStrict" select="'true'"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:technology/process:technologicalApplicability[@xml:lang='en']"/>
            <xsl:with-param name="elementDesc" select="'technical purpose (in English)'"/>
            <xsl:with-param name="messagePrefix"/>
            <xsl:with-param name="nonEmptyStrict" select="'true'"/>
        </xsl:call-template>

        <!-- Publisher of the data set -->
        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:other/epd2:referenceToPublisher[@refObjectId]"/>
            <xsl:with-param name="elementDesc" select="'publisher of the dataset'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <!-- data set generator/modeller -->
        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:dataGenerator/common:referenceToPersonOrEntityGeneratingTheDataSet[@refObjectId]"/>
            <xsl:with-param name="elementDesc" select="'data set generator/modeller'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <!-- Copyright -->
        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:copyright"/>
            <xsl:with-param name="elementDesc" select="'copyright'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <!-- License type -->
        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:licenseType"/>
            <xsl:with-param name="elementDesc" select="'license type'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <!-- Access and use restrictions -->
        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:accessRestrictions"/>
            <xsl:with-param name="elementDesc" select="'access and use restrictions'"/>
            <xsl:with-param name="messagePrefix"/>
            <xsl:with-param name="nonEmptyStrict" select="'true'"/>
        </xsl:call-template>

        <xsl:apply-templates/>

    </xsl:template>

    <xsl:template match="*[local-name()='classificationInformation']" priority="1000"/>

</xsl:stylesheet>
